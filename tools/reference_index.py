# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Build, validate and search the reference index: a finding aid to the reference collection.

The working files live under work/reference-index/ (untracked): the inventory, the per-page text,
the chunks given to the indexing agents and their outputs. The tracked index is written to
notes/reference-index/. Tracked files name a source only by its source id; anything specific to
the local copies (their file names, special handling) lives in the untracked overrides file,
keyed by content hash.

Source ids are the project's bibliography (BibTeX) keys: the ids of data/sources/index.yaml and the
keys of the monographs' extra_refs.bib. The map from source id to local file is the untracked
references/SOURCES.json (`path ID` prints a copy's location).

Subcommands: scan, extract, plan, check-ident, check-chunk, check-source, outline, assemble,
check, find, stats, path, seed-map.
"""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor, as_completed
import difflib
import functools
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import unicodedata

import yaml

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / "work/reference-index"
INDEX = ROOT / "notes/reference-index"
SOURCES_YAML = ROOT / "data/sources/index.yaml"
EXTRA_BIBS = "monographs/*/extra_refs.bib"
MAP_NAME = "SOURCES.json"

DOC_FORMATS = {".pdf": "pdf", ".djvu": "djvu", ".djv": "djvu", ".epub": "epub"}
IDENT_KINDS = {"book", "monograph", "handbook", "encyclopedia", "survey", "paper",
               "problem-collection", "lecture-notes", "other"}
ITEM_KINDS = {"definition", "theorem", "proposition", "lemma", "corollary", "example",
              "construction", "problem", "exercise", "axiom", "notation", "remark", "table", "other"}
QUALITIES = ("good", "partial", "poor")
KEBAB = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")

CHUNK_CHARS = 36_000
CHUNK_PAGES = 14
CHUNK_LINES = 1_500
TINY_TAIL = 9_000
FRONT_PAGES = 6
FRONT_SCAN = 30
FRONT_CHARS = 30_000
SUMMARY_WORDS = 40
QUOTE_WORDS = 30
VERBATIM_RUN = 12
OUTLINE_CHARS = 60_000
COVERAGE_START = "<!-- coverage:start -->"
COVERAGE_END = "<!-- coverage:end -->"
MARKER = re.compile(r"^=== (?:PDF page|unit) (\d+)\b.*===\s*$")
TELLTALES = [re.compile(p, re.I) for p in (
    r"\.pdf\b", r"\.djvu?\b", r"\.epub\b", r"anna.s archive", r"\b[0-9a-f]{32}\b")]


KIND_WORDS = {"theorem": "theorem", "proposition": "proposition", "lemma": "lemma", "corollary": "corollary",
              "definition": "definition", "example": "example", "problem": "problem", "exercise": "exercise",
              "question": "problem", "conjecture": "problem"}
WARN_CAP = 12
REREAD = "re-read that page; add an item for anything missed; if nothing is missing, ignore this warning"


def phrase_regex(phrases):
    return re.compile("|".join(r"\b" + r"\s+".join(map(re.escape, p.split())) for p in phrases), re.I)


DEFINITION_CUES = phrase_regex(["is called", "are called", "we say that", "is said to be", "are said to be",
                                "is defined", "by definition", "we call", "denoted by"])
QUESTION_CUES = re.compile(phrase_regex(["it is not known", "is not known whether", "it is unknown", "remains open",
                                         "is still open", "open problem", "open question", "we do not know",
                                         "asked whether", "asks whether", "the question whether"]).pattern
                           + r"|^\s*(?:Question|Problem)\s*(?:\d|\.)", re.I | re.M)
SUSPICIOUS = ("less than aleph", "less than omega", "raised to the successor", "to the power of the successor")


def label_kind(label):
    """The kind a label's first word demands (None if it names no kind)."""
    match = re.search(r"[A-Za-z]+", label or "")
    if not match:
        return None
    word = match.group().lower()
    return KIND_WORDS.get(word) or KIND_WORDS.get(word.removesuffix("s"))


def cue_context(text, match):
    a, b = max(0, match.start() - 30), min(len(text), match.end() + 30)
    return " ".join(text[a:b].split())


def cue_warnings(report, pages, items, headings, regex, wanted, what, advice):
    """Warn about pages with a cue and no item of a wanted kind on or next to the page."""
    near = defaultdict(set)
    for it in items:
        if isinstance(it, dict) and it.get("kind") in wanted and type(it.get("pdf_page")) is int:
            near[it["pdf_page"]].add(it["kind"])
    found = []
    quiet = not items and not headings
    for n in sorted(pages):
        matches = list(regex.finditer(pages[n]))
        if not matches or (quiet and len(matches) < 3):
            continue
        if any(m in near for m in ((n - 1, n, n + 1) if advice == "q" else (n - 1, n))):
            continue
        found.append(f"PDF page {n} has the phrase \"{cue_context(pages[n], matches[0])}\" "
                     f"but no {what} item; {REREAD}")
    for line in found[:WARN_CAP]:
        report.warn(line)
    if len(found) > WARN_CAP:
        report.warn(f"{len(found) - WARN_CAP} more pages like the above were suppressed ({what} check)")


# ---------------------------------------------------------------- utilities

def die(message):
    print(message, file=sys.stderr)
    raise SystemExit(2)


def load_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def write_json(path, data, compact=False):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(data, ensure_ascii=False, separators=(",", ":")) if compact else \
        json.dumps(data, ensure_ascii=False, indent=1)
    path.write_text(text + "\n", encoding="utf-8")


def atomic_write(path, text):
    path = Path(path)
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(text, encoding="utf-8")
    tmp.replace(path)


def references_dir(given=None):
    if given:
        return Path(given).resolve()
    local = ROOT / "references"
    if local.is_dir():
        return local
    common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
                            cwd=ROOT, capture_output=True, text=True)
    if common.returncode == 0:
        candidate = Path(common.stdout.strip()).parent / "references"
        if candidate.is_dir():
            return candidate
    die("cannot find the references directory; pass --references DIR")


def sha256(path):
    digest = hashlib.sha256()
    with open(path, "rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def run(args, **kw):
    return subprocess.run(args, capture_output=True, text=True, **kw)


def letters(text):
    return sum(ch.isalpha() for ch in text)


_SENTENCE_SPLIT_RE = re.compile(r"(?<=[.!?])[\"')\]]*\s+(?=[\"'(\[]?[A-Z])")
_SENTENCE_ABBREV_RE = re.compile(
    r"(?:\b(?:e\.g|i\.e|cf|resp|Thm|Prop|Def|Ex|Cor|Lem|Ch|Sec|"
    r"vol|no|pp?|Fig|St|Mr|Dr|al|viz|etc)\.|\b[A-Z]\.)$"
)


def words(text):
    return text.split()


def page_name(n):
    return f"p{n:04d}.txt"


def normalize_text(text):
    """Lower-case word tokens, tolerant of ligatures, hyphenation, accents and OCR spacing."""
    text = unicodedata.normalize("NFKC", text)
    text = text.replace("Ý", "fi").replace("ﬁ", "fi").replace("ﬂ", "fl").replace("’", "'")
    text = re.sub(r"(\w)-\s*\n\s*(\w)", r"\1\2", text)
    text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode().lower()
    return re.findall(r"[a-z0-9]+", text)


def sentences(text):
    text = text.strip()
    if not text:
        return []
    parts = _SENTENCE_SPLIT_RE.split(text)
    if len(parts) == 1:
        return parts
    merged = []
    for part in parts:
        if merged and _SENTENCE_ABBREV_RE.search(merged[-1]):
            merged[-1] += " " + part
        else:
            merged.append(part)
    return merged


# ---------------------------------------------------------------- labels

LABEL_WORDS = ("theorem", "lemma", "proposition", "corollary", "definition", "example",
               "problem", "question", "conjecture", "exercise")
_WORD = "|".join(LABEL_WORDS)
_NUM = r"\d+(?:\s?\.\s?\d+)*[a-z]?"
LABEL_BEFORE = re.compile(rf"^\s*(?P<word>(?:{_WORD})s?)\s+(?P<num>{_NUM})(?P<rest>.*)$", re.I)
LABEL_AFTER = re.compile(rf"^\s*(?P<num>{_NUM})(?P<dot>\s?\.)?\s+(?P<word>(?:{_WORD})s?)\b(?P<rest>.*)$",
                         re.I)


SMALL_CAPS = re.compile(r"^(\s*)([A-Z]) ([A-Z]{3,})\b")  # "T HEOREM 6.2" from small capitals


def canonical_label(word, num):
    word = word.lower().removesuffix("s") if word.lower() not in LABEL_WORDS else word
    number = re.sub(r"\s+", "", num).rstrip(".")
    return f"{word.capitalize()} {number}"


def detect_labels(line):
    """A numbered label at the start of a line, or None. Favours precision over recall."""
    line = SMALL_CAPS.sub(r"\1\2\3", line)
    match = LABEL_BEFORE.match(line) or LABEL_AFTER.match(line)
    if match and re.fullmatch(r"(?i)(problem|exercise|question)s", match["word"]):
        return None  # "2.7. Problems": a section of exercises, not an item
    match = LABEL_BEFORE.match(line)
    if match:
        word, num, rest = match["word"], match["num"], match["rest"]
        if not (word.istitle() or word.isupper()):
            return None
        if rest and not re.match(r"^\s*(?:$|[.:(\[—–-]|\s[A-Z(\[]|\s?\.)", rest):
            return None
        return canonical_label(word, num)
    match = LABEL_AFTER.match(line)
    if match:
        word, num, rest = match["word"], match["num"], match["rest"]
        if not (word.istitle() or word.isupper()):
            return None
        if "." not in num and not match["dot"]:
            return None
        if rest and not re.match(r"^\s*(?:$|[.:(\[—–-]|[A-Z(\[])", rest):
            return None
        return canonical_label(word, num)
    return None


def label_key(label, kind=""):
    """Normalised (word, number) form of a printed label; '3.1.9. Theorem' == 'Theorem 3.1.9'."""
    text = SMALL_CAPS.sub(r"\1\2\3", unicodedata.normalize("NFKC", label or "")).lower()
    word = next((w for w in LABEL_WORDS if re.search(rf"\b{w}", text)), None)
    num = re.search(r"\d+(?:\s?\.\s?\d+)*[a-z]?\b", text)
    if not num:
        return None
    word = word or (kind if kind in LABEL_WORDS else "")
    return (word, re.sub(r"\s+", "", num.group()).rstrip("."))


# ---------------------------------------------------------------- scan

def load_overrides(work):
    path = work / "overrides.json"
    return load_json(path) if path.exists() else {}


def pdf_pages(path):
    out = run(["pdfinfo", str(path)]).stdout
    match = re.search(r"^Pages:\s+(\d+)", out, re.M)
    return int(match.group(1)) if match else None


def djvu_pages(path):
    out = run(["djvused", "-e", "n", str(path)]).stdout.strip()
    return int(out) if out.isdigit() else None


def pdf_page_text(path, n, layout=True):
    args = ["pdftotext", "-enc", "UTF-8", "-f", str(n), "-l", str(n)]
    if layout:
        args.append("-layout")
    return run(args + [str(path), "-"]).stdout


def djvu_page_text(path, n):
    return run(["djvutxt", f"--page={n}", str(path)]).stdout


_DICTIONARY = None


def dictionary():
    global _DICTIONARY
    if _DICTIONARY is None:
        path = Path("/usr/share/dict/words")
        _DICTIONARY = {w.strip().lower() for w in path.read_text().splitlines()} if path.exists() else set()
    return _DICTIONARY


def word_rate(text):
    """Fraction of the longer alphabetic tokens that are English words (None without a word list)."""
    vocab = dictionary()
    tokens = [t.lower() for t in re.findall(r"[A-Za-z]{4,}", text)]
    if not vocab or not tokens:
        return None if not vocab else 0.0
    return sum(any(t[:len(t) - cut] in vocab for cut in (0, 1, 2, 3)) for t in tokens) / len(tokens)


def sample_layer(fmt, path, pages):
    """Median letters and word tokens per sampled page, and the English-word rate of the sample."""
    if not pages:
        return 0, 0, None
    picks = sorted({max(1, min(pages, round(pages * f))) for f in (0.2, 0.35, 0.5, 0.65, 0.8)})
    if pages <= 6:
        picks = list(range(1, pages + 1))
    reader = pdf_page_text if fmt == "pdf" else djvu_page_text
    texts = [reader(path, n, layout=False) if fmt == "pdf" else reader(path, n) for n in picks]
    tokens = [len(re.findall(r"[A-Za-z]{4,}", t)) for t in texts]
    rate = word_rate("\n".join(texts))
    return int(statistics.median(letters(t) for t in texts)), int(statistics.median(tokens)), rate


def epub_units(cache_dir):
    files = sorted(Path(cache_dir).glob("*.txt"))
    front = ["title", "copyright", "contents", "preface"]
    back = ["historical-notes", "bibliography", "index", "footnote"]

    def order(path):
        stem = path.stem
        if stem.startswith("front-"):
            rest = stem[6:]
            return (0, front.index(rest) if rest in front else len(front), rest)
        if stem.startswith("back-"):
            rest = stem[5:]
            return (2, back.index(rest) if rest in back else len(back), rest)
        match = re.match(r"ch(\d+)-(intro|s(\d+))", stem)
        if match:
            return (1, int(match[1]), -1 if match[2] == "intro" else int(match[3]))
        return (1, 999, stem)
    return sorted(files, key=order)


def cmd_scan(args):
    work, refs = Path(args.work), references_dir(args.references)
    work.mkdir(parents=True, exist_ok=True)
    overrides = load_overrides(work)
    paths = sorted(p for p in refs.iterdir()
                   if p.is_file() and not p.name.startswith(".") and p.name != MAP_NAME)
    # prefer the plain name over " (1)" / " (2)" copies when bytes are identical
    paths.sort(key=lambda p: (bool(re.search(r" \(\d+\)$", p.stem)), len(p.name), p.name))
    records, seen = [], {}
    for path in paths:
        digest = sha256(path)
        fmt = DOC_FORMATS.get(path.suffix.lower())
        rec = dict(key="f" + digest[:8], path=str(path), name=path.name, format=fmt or path.suffix.lower().lstrip("."),
                   size=path.stat().st_size, sha256=digest, pages=None, text_layer=None,
                   sample_letters=None, mode=None, skip=None, description="")
        override = overrides.get(digest, {})
        rec["description"] = override.get("description", "")
        if override.get("copy_of"):
            rec["copy_of"] = override["copy_of"]
        if fmt is None:
            rec["skip"] = "not a document to index"
        elif digest in seen:
            rec["skip"] = f"exact duplicate of {seen[digest]}"
        elif override.get("skip"):
            rec["skip"] = override["skip"]
        seen.setdefault(digest, rec["key"])
        if fmt and not rec["skip"] or fmt and args.all_pages:
            if fmt == "pdf":
                rec["pages"] = pdf_pages(path)
            elif fmt == "djvu":
                rec["pages"] = djvu_pages(path)
            if fmt in {"pdf", "djvu"} and not rec["skip"]:
                lets, toks, rate = sample_layer(fmt, path, rec["pages"])
                rec.update(sample_letters=lets, sample_words=toks,
                           word_rate=None if rate is None else round(rate, 2))
                rec["text_layer"] = lets >= 200 and toks >= 30 and (rate is None or rate >= 0.6)
        if fmt and not rec["skip"]:
            if "units" in override:
                rec["mode"] = "units"
                rec["pages"] = len(epub_units(override["units"]["dir"]))
            elif "cache" in override:
                rec["mode"] = "cache"
            elif override.get("ocr") or not rec["text_layer"]:
                rec["mode"] = "ocr"
            else:
                rec["mode"] = "layer"
            if fmt == "epub" and rec["mode"] != "units":
                rec["skip"] = "EPUB without a units override"
        records.append(rec)
        print(f"{rec['key']} {rec['format']:5} {rec['pages'] or '-':>5} {rec['mode'] or '-':6} "
              f"{rec['skip'] or ''} {rec['description']}", flush=True)
    records.sort(key=lambda r: (r["skip"] is not None, r["key"], r["name"]))
    write_json(work / "files.json", dict(references=str(refs), files=records))
    active = [r for r in records if not r["skip"]]
    print(f"{len(active)} files to index ({sum(r['pages'] or 0 for r in active)} pages), "
          f"{len(records) - len(active)} skipped -> {work / 'files.json'}")


def active_files(work, only=None):
    data = load_json(work / "files.json")
    files = [r for r in data["files"] if not r["skip"]]
    if only:
        wanted = set(only.split(","))
        files = [r for r in files if r["key"] in wanted]
        missing = wanted - {r["key"] for r in files}
        if missing:
            die("unknown or skipped keys: " + ", ".join(sorted(missing)))
    return files


# ---------------------------------------------------------------- extract

def ocr_page(fmt, path, n, tmpdir):
    base = Path(tmpdir) / f"{hashlib.md5(f'{path}{n}'.encode()).hexdigest()}"
    if fmt == "pdf":
        run(["pdftoppm", "-r", "300", "-gray", "-png", "-singlefile", "-f", str(n), "-l", str(n),
             str(path), str(base)], check=True)
        image = base.with_suffix(".png")
    else:
        image = base.with_suffix(".tif")
        run(["ddjvu", "-format=tiff", f"-page={n}", "-mode=black", str(path), str(image)], check=True)
    env = dict(os.environ, OMP_THREAD_LIMIT="1")
    out = run(["tesseract", str(image), "stdout", "--psm", "3", "-l", "eng"], env=env).stdout
    image.unlink(missing_ok=True)
    return out


def extract_page(rec, n, override, outdir, tmpdir):
    target = outdir / page_name(n)
    if target.exists():
        return None
    fmt, path, mode = rec["format"], rec["path"], rec["mode"]
    method = mode
    if mode == "cache":
        cache = override["cache"]
        source = Path(cache["dir"]) / cache.get("pattern", "{n:03d}.txt").format(n=n)
        if source.exists():
            text = source.read_text(encoding="utf-8", errors="replace")
        else:
            text, method = ocr_page(fmt, path, n, tmpdir), "ocr"
    elif mode == "ocr":
        text = ocr_page(fmt, path, n, tmpdir)
    else:
        if fmt == "pdf":
            text = pdf_page_text(path, n, layout=override.get("pdftotext", "layout") == "layout")
        else:
            text = djvu_page_text(path, n)
        if letters(text) < 40:
            ocr = ocr_page(fmt, path, n, tmpdir)
            if letters(ocr) > letters(text) + 20:
                text, method = ocr, "ocr"
    atomic_write(target, text.replace("\f", ""))
    return method


def unit_name(lines, common):
    lines = [l for l in lines if l != common][:3]
    if not lines:
        return ""
    if re.fullmatch(r"(?i)(chapter|part)\s+\w+", lines[0]) and len(lines) > 1:
        return f"{lines[0]}: {lines[1]}"
    return lines[0]


def extract_units(rec, override, outdir):
    units = epub_units(override["units"]["dir"])
    texts = [path.read_text(encoding="utf-8", errors="replace") for path in units]
    heads = [[line.strip() for line in text.splitlines() if line.strip()][:4] for text in texts]
    firsts = Counter(h[0] for h in heads if h)
    common = firsts.most_common(1)[0][0] if firsts and firsts.most_common(1)[0][1] >= 3 else None
    names = []
    for n, (path, text, head) in enumerate(zip(units, texts, heads), 1):
        names.append(dict(unit=n, name=(unit_name(head, common) or path.stem)[:120], file=path.stem))
        target = outdir / page_name(n)
        if not target.exists():
            atomic_write(target, text)
    write_json(outdir / "units.json", names)


def cmd_extract(args):
    work = Path(args.work)
    overrides = load_overrides(work)
    files = active_files(work, args.only)
    (work / "src").mkdir(parents=True, exist_ok=True)
    tmpdir = Path(tempfile.mkdtemp(prefix="ocr-", dir=work))
    jobs = []
    for rec in files:
        override = overrides.get(rec["sha256"], {})
        outdir = work / "text" / rec["key"]
        outdir.mkdir(parents=True, exist_ok=True)
        if rec["format"] in {"pdf", "djvu"}:
            link = work / "src" / f"{rec['key']}.{rec['format']}"
            if not link.is_symlink():
                link.symlink_to(rec["path"])
        if rec["mode"] == "units":
            extract_units(rec, override, outdir)
            continue
        for n in range(1, rec["pages"] + 1):
            if not (outdir / page_name(n)).exists():
                jobs.append((rec, n, override, outdir))
    # OCR pages first: they are the slow ones
    jobs.sort(key=lambda j: j[0]["mode"] != "ocr")
    print(f"{len(jobs)} pages to extract", flush=True)
    methods = defaultdict(Counter)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = {pool.submit(extract_page, rec, n, ov, out, tmpdir): (rec["key"], n)
                   for rec, n, ov, out in jobs}
        for i, future in enumerate(as_completed(futures), 1):
            key, n = futures[future]
            try:
                methods[key][future.result()] += 1
            except subprocess.CalledProcessError as error:
                print(f"{key} page {n}: {error}", file=sys.stderr, flush=True)
            if i % 100 == 0:
                print(f"{i}/{len(jobs)} pages", flush=True)
    shutil.rmtree(tmpdir, ignore_errors=True)
    for rec in files:
        outdir = work / "text" / rec["key"]
        meta_path = outdir / "meta.json"
        meta = load_json(meta_path) if meta_path.exists() else dict(key=rec["key"], methods={})
        for method, count in methods[rec["key"]].items():
            meta["methods"][method] = meta["methods"].get(method, 0) + count
        done = sum(1 for n in range(1, rec["pages"] + 1) if (outdir / page_name(n)).exists())
        meta.update(mode=rec["mode"], pages=rec["pages"], done=done)
        write_json(meta_path, meta)
        if done < rec["pages"]:
            print(f"{rec['key']}: {done}/{rec['pages']} pages extracted", file=sys.stderr)
    print("extract finished")


# ---------------------------------------------------------------- plan

def clean_page(text):
    lines = [re.sub(r" {3,}", "  ", line.rstrip()).strip() for line in text.splitlines()]
    out = []
    for line in lines:
        if line or (out and out[-1]):
            out.append(line)
    while out and not out[-1]:
        out.pop()
    return "\n".join(out)


def read_pages(work, rec):
    outdir = work / "text" / rec["key"]
    pages = []
    for n in range(1, rec["pages"] + 1):
        path = outdir / page_name(n)
        pages.append((n, clean_page(path.read_text(encoding="utf-8")) if path.exists() else ""))
    names = {}
    if (outdir / "units.json").exists():
        names = {u["unit"]: u["name"] for u in load_json(outdir / "units.json")}
    return pages, names


def marker(n, names, part=None):
    if names:
        suffix = f" (part {part})" if part else ""
        return f"=== unit {n}: {names.get(n, '')}{suffix} ==="
    return f"=== PDF page {n}{f' (part {part})' if part else ''} ==="


def split_long(n, text):
    """Split a page longer than the chunk budget at paragraph breaks."""
    if len(text) <= CHUNK_CHARS and text.count("\n") < CHUNK_LINES:
        return [(n, None, text)]
    parts, current = [], []
    for para in text.split("\n\n"):
        if current and (sum(len(p) for p in current) + len(para) > CHUNK_CHARS * 0.8
                        or sum(p.count("\n") + 2 for p in current) > CHUNK_LINES * 0.8):
            parts.append("\n\n".join(current))
            current = []
        current.append(para)
    parts.append("\n\n".join(current))
    return [(n, i, part) for i, part in enumerate(parts, 1)]


def make_chunks(pages, names):
    blocks = [b for n, text in pages for b in split_long(n, text)]
    blocks = [(n, part, f"{marker(n, names, part)}\n{text}\n") for n, part, text in blocks]
    chunks, current = [], []

    def size(block_list):
        return (sum(len(b[2]) for b in block_list), sum(b[2].count("\n") for b in block_list),
                len({b[0] for b in block_list}))
    for block in blocks:
        chars, lines, npages = size(current + [block])
        if current and (chars > CHUNK_CHARS or lines > CHUNK_LINES or npages > CHUNK_PAGES):
            chunks.append(current)
            current = []
        current.append(block)
    if current:
        merged = size(chunks[-1] + current) if chunks else None
        if chunks and size(current)[0] < TINY_TAIL and merged[0] <= CHUNK_CHARS * 1.25 \
                and merged[1] <= CHUNK_LINES:
            chunks[-1].extend(current)
        else:
            chunks.append(current)
    return chunks


def looks_like_contents(text):
    lines = [l for l in text.splitlines() if l.strip()]
    numbered = sum(bool(re.search(r"(?:\.\s?){3,}\s*\d+\s*$|\s\d{1,4}\s*$", l)) for l in lines)
    return bool(re.search(r"\bcontents\b", text, re.I)) and numbered >= 5 or numbered >= 15


def expected_labels(chunk_blocks):
    found = {}
    for n, _part, text in chunk_blocks:
        for line in text.splitlines()[1:]:
            label = detect_labels(line)
            if label:
                found.setdefault(label, []).append(n)
    return [dict(label=label, pdf_page=pages[0], pages=sorted(set(pages)))
            for label, pages in found.items()]


@functools.lru_cache(maxsize=4)
def bibliography_ids(text):
    """The source ids of a bibliography (the text of data/sources/index.yaml): parsed once per
    text, as one run checks the index against it several times."""
    try:
        from topology_by_example.yaml_load import safe_load_yaml
        data = safe_load_yaml(text)
    except ImportError:
        data = yaml.safe_load(text)
    return frozenset(e["id"] for e in data)


def bibliography():
    """The project's BibTeX keys: {id: (origin, authors, year, title)}.

    The ids of data/sources/index.yaml (the monograph generator keys each entry by its id) and the
    keys of the monographs' extra_refs.bib files."""
    keys = {}
    for e in yaml.safe_load(SOURCES_YAML.read_text(encoding="utf-8")):
        keys[e["id"]] = ("index.yaml", "; ".join(e.get("authors") or []), e.get("year") or "",
                         " ".join(str(e.get("title") or "").split()))
    for bib in sorted(ROOT.glob(EXTRA_BIBS)):
        text = bib.read_text(encoding="utf-8")
        for match in re.finditer(r"@\w+\s*\{\s*([^,\s]+)\s*,(.*?)(?=\n@|\Z)", text, re.S):
            key, body = match.group(1), match.group(2)

            def field(name):
                m = re.search(rf"\b{name}\s*=\s*(\{{(?:[^{{}}]|\{{[^{{}}]*\}})*\}}|\"[^\"]*\"|\w+)", body, re.I)
                return " ".join(re.sub(r"[{}\"]", "", m.group(1)).split()) if m else ""
            keys.setdefault(key, ("extra_refs.bib", field("author").replace(" and ", "; "),
                                  field("year"), field("title")))
    return keys


def write_known_sources(work):
    keys = bibliography()
    lines = ["# id | authors | year | title | where the key is defined "
             "(index.yaml = data/sources/index.yaml; extra_refs.bib = a monograph's extra bibliography)"]
    lines += [f"{key} | {a} | {y} | {t} | {origin}" for key, (origin, a, y, t) in keys.items()]
    (work / "known-sources.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    return set(keys)


def cmd_plan(args):
    work = Path(args.work)
    write_known_sources(work)
    files = active_files(work, args.only)
    plan = dict(root=str(work.resolve()), tool="uv run tools/reference_index.py", files=[])
    total = 0
    for rec in files:
        pages, names = read_pages(work, rec)
        missing = [n for n, text in pages if not (work / "text" / rec["key"] / page_name(n)).exists()]
        if missing:
            print(f"{rec['key']}: {len(missing)} pages not extracted; run extract first", file=sys.stderr)
            continue
        cdir = work / "chunks" / rec["key"]
        chunks = make_chunks(pages, names)
        entry_chunks = []
        if cdir.exists():
            shutil.rmtree(cdir)
        cdir.mkdir(parents=True, exist_ok=True)
        for i, blocks in enumerate(chunks, 1):
            cid = f"{rec['key']}-c{i:03d}"
            path = cdir / f"{cid}.txt"
            path.write_text("\n".join(b[2] for b in blocks), encoding="utf-8")
            write_json(cdir / f"{cid}.expect.json",
                       dict(chunk=cid, labels=expected_labels(blocks)))
            entry_chunks.append(dict(id=cid, path=str(path.resolve()),
                                     first=blocks[0][0], last=blocks[-1][0]))
        front_parts, used, substantial = [], 0, 0
        for n, text in pages[:FRONT_SCAN]:
            # the first pages with real text (covers and blank pages do not count), and contents pages
            if substantial < FRONT_PAGES or looks_like_contents(text):
                substantial += letters(text) >= 200
                block = f"{marker(n, names)}\n{text}\n"
                if used + len(block) > FRONT_CHARS:
                    block = block[:max(0, FRONT_CHARS - used)]
                front_parts.append(block)
                used += len(block)
                if used >= FRONT_CHARS:
                    break
        front = cdir / "front.txt"
        front.write_text("\n".join(front_parts), encoding="utf-8")
        if args.max_chunks_per_file:
            entry_chunks = entry_chunks[:args.max_chunks_per_file]
        total += len(entry_chunks)
        pdf = work / "src" / f"{rec['key']}.pdf"
        plan["files"].append(dict(key=rec["key"], format=rec["format"], pages=rec["pages"],
                                  text={"units": "cache"}.get(rec["mode"], rec["mode"]),
                                  pdf=str(pdf.resolve()) if rec["format"] == "pdf" else None,
                                  front=str(front.resolve()), chunks=entry_chunks))
    out = Path(args.output) if args.output else work / "plan.json"
    write_json(out, plan, compact=True)
    print(f"{len(plan['files'])} files, {total} chunks -> {out}")


# ---------------------------------------------------------------- validators

class Report:
    def __init__(self):
        self.errors, self.warnings = [], []

    def error(self, message):
        self.errors.append(message)

    def warn(self, message):
        self.warnings.append(message)

    def emit(self):
        if self.errors:
            print(f"{len(self.errors)} error(s); fix each and run the check again:")
            for i, message in enumerate(self.errors, 1):
                print(f"{i}. {message}")
        if self.warnings:
            print(f"{len(self.warnings)} warning(s) (fix if you can; not required):")
            for i, message in enumerate(self.warnings, 1):
                print(f"W{i}. {message}")
        if not self.errors:
            print("OK")
        return 1 if self.errors else 0


def need(report, data, key, kind, where="", nonempty=False):
    value = data.get(key) if isinstance(data, dict) else None
    label = f"{where}{key}"
    if key not in data:
        report.error(f"missing field \"{label}\"; add it")
        return None
    if kind is int and (type(value) is not int):
        report.error(f"\"{label}\" must be an integer (a number without quotes), got {value!r}")
        return None
    if kind is not int and not isinstance(value, kind):
        name = {str: "a string", list: "a list", bool: "true or false", dict: "an object"}.get(kind, kind)
        report.error(f"\"{label}\" must be {name}, got {type(value).__name__}")
        return None
    if nonempty and not value:
        report.error(f"\"{label}\" must not be empty")
        return None
    return value


def unknown_keys(report, data, allowed, where=""):
    for key in data:
        if key not in allowed:
            report.warn(f"unknown field \"{where}{key}\" will be ignored; remove it")


def known_ids(work):
    path = work / "known-sources.txt"
    if not path.exists():
        return set()
    return {line.split("|")[0].strip() for line in path.read_text(encoding="utf-8").splitlines()
            if line.strip() and not line.startswith("#")}


def file_pages(work, key):
    path = work / "files.json"
    if not path.exists():
        return None
    for rec in load_json(path)["files"]:
        if rec["key"] == key and not rec["skip"]:
            return rec["pages"]
    return None


BIB_FIELDS = ("edition", "publisher", "isbn", "journal", "volume", "pages")
IDENT_FIELDS = ("key", "source_id", "existing_id", "title", "authors", "year", "kind", *BIB_FIELDS,
                "edition_note", "subject", "toc_pages", "page_offset_note", "notes")


def validate_ident(data, ids, pages=None, expected_key=None):
    report = Report()
    if not isinstance(data, dict):
        report.error("the file must contain one JSON object")
        return report
    unknown_keys(report, data, IDENT_FIELDS)
    key = need(report, data, "key", str, nonempty=True)
    if key and expected_key and key != expected_key:
        report.error(f"\"key\" is {key!r} but the file is for {expected_key!r}; set key to {expected_key!r}")
    sid = need(report, data, "source_id", str, nonempty=True)
    existing = need(report, data, "existing_id", bool)
    if sid is not None and not KEBAB.match(sid):
        report.error(f"\"source_id\" {sid!r} must be kebab-case: lower-case letters and digits "
                     "joined by single hyphens, in the style author-year-keyword, e.g. 'kunen-1980-set-theory'")
    if sid and existing is True and ids and sid not in ids:
        close = difflib.get_close_matches(sid, sorted(ids), n=3)
        report.error(f"\"existing_id\" is true but {sid!r} is not in known-sources.txt"
                     + (f" (did you mean {', '.join(close)}?)" if close else "")
                     + "; use an id from that file exactly, or set existing_id to false and propose a new id")
    if sid and existing is False and sid in ids:
        report.error(f"\"existing_id\" is false but {sid!r} is already an id in known-sources.txt; "
                     "if this file is that source set existing_id to true, otherwise choose a different new id")
    need(report, data, "title", str, nonempty=True)
    authors = need(report, data, "authors", list)
    if authors is not None and not all(isinstance(a, str) and a.strip() for a in authors):
        report.error("\"authors\" must be a list of non-empty strings (names as printed)")
    if "year" not in data:
        report.error("missing field \"year\"; give the year as an integer, or null if unknown")
    elif data["year"] is not None and (type(data["year"]) is not int or not 1500 <= data["year"] <= 2100):
        report.error(f"\"year\" must be an integer year or null, got {data['year']!r}")
    kind = need(report, data, "kind", str)
    if kind is not None and kind not in IDENT_KINDS:
        report.error(f"\"kind\" {kind!r} must be one of: {', '.join(sorted(IDENT_KINDS))}")
    for field in BIB_FIELDS:
        if field not in data:
            report.error(f"missing field \"{field}\"; give it as printed on the title page or first page, "
                         "or null if it is not shown there (never guess)")
        elif data[field] is not None and not (isinstance(data[field], str) and data[field].strip()):
            report.error(f"\"{field}\" must be a non-empty string or null")
    need(report, data, "edition_note", str)
    subject = need(report, data, "subject", str, nonempty=True)
    if subject and len(sentences(subject)) > 1:
        report.error("\"subject\" must be one sentence; shorten it")
    toc = need(report, data, "toc_pages", list)
    if toc is not None:
        for n in toc:
            if type(n) is not int or n < 1 or (pages and n > pages):
                report.error(f"\"toc_pages\" entry {n!r} must be a PDF page number between 1 and {pages or 'the page count'}")
    need(report, data, "page_offset_note", str)
    need(report, data, "notes", str)
    return report


def chunk_pages(text):
    """Map page number -> text for a chunk file, joining split parts."""
    pages, current = {}, None
    for line in text.splitlines():
        match = MARKER.match(line)
        if match:
            current = int(match.group(1))
            pages.setdefault(current, "")
        elif current is not None:
            pages[current] += line + "\n"
    return pages


def find_quote(quote, haystack, threshold=0.8):
    """Whether a quote occurs in the text, allowing small OCR-level differences."""
    q, t = normalize_text(quote), normalize_text(haystack)
    if not q:
        return True
    n = len(q)
    if " ".join(q) in " ".join(t):
        return True
    matcher = difflib.SequenceMatcher(None, autojunk=False)
    matcher.set_seq2(q)
    best = 0.0
    for start in range(0, max(1, len(t) - n + 1)):
        window = t[start:start + n + 2]
        if not set(window) & set(q):
            continue
        matcher.set_seq1(window)
        if matcher.quick_ratio() <= best:
            continue
        best = max(best, matcher.ratio())
        if best >= threshold:
            return True
    return False


def verbatim_run(summary, ngrams):
    tokens = normalize_text(summary)
    return any(tuple(tokens[i:i + VERBATIM_RUN]) in ngrams
               for i in range(len(tokens) - VERBATIM_RUN + 1))


def validate_chunk(data, pages, expected, chunk_id=None):
    """pages: {page: text} of the chunk; expected: labels from the sidecar."""
    report = Report()
    if not isinstance(data, dict):
        report.error("the file must contain one JSON object")
        return report
    lo, hi = (min(pages), max(pages)) if pages else (0, 0)
    rng = f"between {lo} and {hi}"
    allowed = ("chunk", "source_key", "summary", "text_quality", "headings", "conventions",
               "items", "dismissed_labels")
    unknown_keys(report, data, allowed)
    cid = need(report, data, "chunk", str, nonempty=True)
    if cid and chunk_id and cid != chunk_id:
        report.error(f"\"chunk\" is {cid!r} but this file is for chunk {chunk_id!r}; set it to {chunk_id!r}")
    skey = need(report, data, "source_key", str, nonempty=True)
    if skey and (chunk_id or cid) and not (chunk_id or cid).startswith(skey + "-c"):
        report.error(f"\"source_key\" must be the part of the chunk id before '-c' ({(chunk_id or cid).split('-c')[0]!r})")
    full = "\n".join(pages.values())
    tokens = normalize_text(full)
    ngrams = {tuple(tokens[i:i + VERBATIM_RUN]) for i in range(len(tokens) - VERBATIM_RUN + 1)}
    summary = need(report, data, "summary", str, nonempty=True)
    if summary:
        if len(sentences(summary)) > 2:
            report.error("\"summary\" must be one or two sentences; shorten it")
        if verbatim_run(summary, ngrams):
            report.error(f"\"summary\" copies {VERBATIM_RUN} or more consecutive words from the source; rewrite it in your own words")
    quality = need(report, data, "text_quality", str)
    if quality is not None and quality not in QUALITIES:
        report.error(f"\"text_quality\" must be one of {', '.join(QUALITIES)}, got {quality!r}")

    def page_ok(value, where):
        if type(value) is not int or not lo <= value <= hi:
            report.error(f"{where}: \"pdf_page\" must be an integer {rng} (the '=== PDF page N ===' "
                         f"marker above the text), got {value!r}")
            return False
        return True

    for i, head in enumerate(need(report, data, "headings", list) or [], 1):
        where = f"headings[{i}]"
        if not isinstance(head, dict):
            report.error(f"{where} must be an object")
            continue
        unknown_keys(report, head, ("level", "number", "title", "pdf_page", "printed_page"), where + ".")
        level = need(report, head, "level", int, where + ".")
        if level is not None and not 1 <= level <= 6:
            report.error(f"{where}.level must be between 1 (chapter) and 6")
        need(report, head, "number", str, where + ".")
        need(report, head, "title", str, where + ".", nonempty=True)
        need(report, head, "printed_page", str, where + ".")
        if "pdf_page" in head:
            page_ok(head["pdf_page"], where)
        else:
            report.error(f"missing field \"{where}.pdf_page\"; add it")
    for i, conv in enumerate(need(report, data, "conventions", list) or [], 1):
        where = f"conventions[{i}]"
        if not isinstance(conv, dict):
            report.error(f"{where} must be an object {{pdf_page, text}}")
            continue
        need(report, conv, "text", str, where + ".", nonempty=True)
        if "pdf_page" in conv:
            page_ok(conv["pdf_page"], where)
        else:
            report.error(f"missing field \"{where}.pdf_page\"; add it")
    items = need(report, data, "items", list) or []
    covered, quoted = set(), 0
    for i, item in enumerate(items, 1):
        if not isinstance(item, dict):
            report.error(f"items[{i}] must be an object")
            continue
        where = f"items[{i}] ({item.get('label') or item.get('name') or 'unlabelled'})"
        unknown_keys(report, item, ("kind", "label", "name", "pdf_page", "printed_page", "summary",
                                    "quote", "keywords"), f"items[{i}].")
        kind = need(report, item, "kind", str, f"items[{i}].")
        if kind is not None and kind not in ITEM_KINDS:
            report.error(f"{where}: \"kind\" {kind!r} must be one of: {', '.join(sorted(ITEM_KINDS))}")
        label = need(report, item, "label", str, f"items[{i}].")
        need(report, item, "name", str, f"items[{i}].")
        need(report, item, "printed_page", str, f"items[{i}].")
        page = item.get("pdf_page")
        good_page = page_ok(page, where) if "pdf_page" in item else report.error(
            f"missing field \"items[{i}].pdf_page\"; add it")
        text = need(report, item, "summary", str, f"items[{i}].", nonempty=True)
        if text:
            if len(words(text)) > SUMMARY_WORDS:
                report.error(f"{where}: \"summary\" has {len(words(text))} words; at most {SUMMARY_WORDS} allowed, shorten it")
            if len(sentences(text)) > 1:
                report.error(f"{where}: \"summary\" must be one sentence")
            if verbatim_run(text, ngrams):
                report.error(f"{where}: \"summary\" copies {VERBATIM_RUN} or more consecutive words from the source; "
                             "rewrite it in your own words (put exact wording only in \"quote\")")
        quote = need(report, item, "quote", str, f"items[{i}].")
        if quote:
            quoted += 1
            if len(words(quote)) > QUOTE_WORDS:
                report.error(f"{where}: \"quote\" has {len(words(quote))} words; at most {QUOTE_WORDS} allowed. "
                             "Shorten it to one exact sentence or set quote to \"\"")
            if len(sentences(quote)) > 1:
                report.error(f"{where}: \"quote\" must be at most one sentence; keep one sentence or set quote to \"\"")
            if good_page:
                near = "\n".join(pages.get(p, "") for p in (page - 1, page, page + 1))
                if not find_quote(quote, near):
                    report.error(f"{where}: \"quote\" was not found in the text near PDF page {page}; "
                                 "copy it exactly from the text or set quote to an empty string")
        keywords = need(report, item, "keywords", list, f"items[{i}].")
        if keywords is not None and not all(isinstance(k, str) for k in keywords):
            report.error(f"{where}: \"keywords\" must be a list of strings")
        want = label_kind(label) if label else None
        if want and kind in ITEM_KINDS and kind != want:
            report.error(f"{where}: the label starts with \"{want}\" (or a word meaning it) but \"kind\" is "
                         f"{kind!r}; set kind to {want!r}")
        if isinstance(text, str):
            low = " ".join(text.lower().split())
            for phrase in SUSPICIOUS:
                if phrase in low:
                    report.warn(f"{where}: \"summary\" says \"{phrase}\"; the extracted text often shows \"≤\" as "
                                "\"<\" and the successor cardinal κ⁺ as a power. State the result as the source "
                                "means it, or describe it qualitatively")
                    break
        if label:
            key = label_key(label, kind or "")
            if key:
                covered.add(key)
    seen = {}
    for i, item in enumerate(items, 1):
        if not (isinstance(item, dict) and isinstance(item.get("label"), str) and item["label"].strip()):
            continue
        if type(item.get("pdf_page")) is not int:
            continue
        ident = (label_key(item["label"], item.get("kind", "")) or " ".join(item["label"].lower().split()),
                 item["pdf_page"])
        if ident in seen:
            report.error(f"items[{seen[ident]}] and items[{i}] both have the label \"{item['label']}\" on PDF "
                         f"page {item['pdf_page']}; merge them into one item, or give items[{i}] an empty label "
                         "if it is a different statement")
        else:
            seen[ident] = i
    if len(items) > 6 and quoted * 2 > len(items):
        report.error(f"{quoted} of {len(items)} items carry a quote; at most half may. Keep quotes only "
                     "where exact wording matters and set the others to \"\"")
    dismissed = set()
    for i, entry in enumerate(need(report, data, "dismissed_labels", list) or [], 1):
        where = f"dismissed_labels[{i}]"
        if not isinstance(entry, dict):
            report.error(f"{where} must be an object {{label, reason}}")
            continue
        label = need(report, entry, "label", str, where + ".", nonempty=True)
        need(report, entry, "reason", str, where + ".", nonempty=True)
        if label and label_key(label):
            dismissed.add(label_key(label))
    for exp in expected:
        key = label_key(exp["label"])
        if key and key not in covered and key not in dismissed:
            report.error(f"label \"{exp['label']}\" appears at the start of a line on PDF page {exp['pdf_page']} "
                         "but no item has it: add an item for it, or add it to dismissed_labels with a "
                         "reason such as 'cross-reference only' or 'OCR artefact'")
    heads = [h for h in data.get("headings") or [] if isinstance(h, dict)]
    cue_warnings(report, pages, items, heads, DEFINITION_CUES, {"definition", "notation"}, "definition", "d")
    cue_warnings(report, pages, items, heads, QUESTION_CUES, {"problem"}, "problem (open question)", "q")
    if not items and len(full) > 3000:
        report.warn("no items in a chunk with substantial text; check that nothing was missed")
    return report


def validate_source(data, pages=None, ident_id=None, expected_key=None):
    report = Report()
    if not isinstance(data, dict):
        report.error("the file must contain one JSON object")
        return report
    unknown_keys(report, data, ("key", "source_id", "overview", "structure", "conventions",
                                "topics", "caveats"))
    key = need(report, data, "key", str, nonempty=True)
    if key and expected_key and key != expected_key:
        report.error(f"\"key\" is {key!r} but the file is for {expected_key!r}")
    sid = need(report, data, "source_id", str, nonempty=True)
    if sid and not KEBAB.match(sid):
        report.error(f"\"source_id\" {sid!r} must be kebab-case")
    if sid and ident_id and sid != ident_id:
        report.error(f"\"source_id\" {sid!r} differs from the identification file ({ident_id!r}); use {ident_id!r}")
    overview = need(report, data, "overview", str, nonempty=True)
    if overview and not 2 <= len(sentences(overview)) <= 5:
        report.error(f"\"overview\" must be 2 to 5 sentences, has {len(sentences(overview))}")
    for i, part in enumerate(need(report, data, "structure", list) or [], 1):
        where = f"structure[{i}]"
        if not isinstance(part, dict):
            report.error(f"{where} must be an object")
            continue
        need(report, part, "number", str, where + ".")
        need(report, part, "title", str, where + ".", nonempty=True)
        first = need(report, part, "first_pdf_page", int, where + ".")
        last = need(report, part, "last_pdf_page", int, where + ".")
        if first is not None and last is not None:
            if first > last or first < 1 or (pages and last > pages):
                report.error(f"{where}: pages {first}-{last} must satisfy 1 <= first <= last <= {pages or 'page count'}")
        summary = need(report, part, "summary", str, where + ".", nonempty=True)
        if summary and len(sentences(summary)) > 1:
            report.error(f"{where}.summary must be one sentence")
    for field in ("conventions", "topics", "caveats"):
        values = need(report, data, field, list)
        if values is not None and not all(isinstance(v, str) and v.strip() for v in values):
            report.error(f"\"{field}\" must be a list of non-empty strings")
    if not data.get("topics"):
        report.warn("\"topics\" is empty")
    return report


def cmd_check_ident(args):
    work, path = Path(args.work), Path(args.path)
    try:
        data = load_json(path)
    except json.JSONDecodeError as error:
        print(f"1 error(s):\n1. the file is not valid JSON: {error}")
        return 1
    key = path.name.split(".")[0]
    return validate_ident(data, known_ids(work), file_pages(work, key), key).emit()


def load_chunk(work, cid):
    key = cid.rsplit("-c", 1)[0]
    base = work / "chunks" / key / cid
    text = Path(str(base) + ".txt")
    if not text.exists():
        die(f"no chunk text {text}")
    expect = Path(str(base) + ".expect.json")
    return chunk_pages(text.read_text(encoding="utf-8")), (load_json(expect)["labels"] if expect.exists() else [])


def cmd_check_chunk(args):
    work, path = Path(args.work), Path(args.path)
    try:
        data = load_json(path)
    except json.JSONDecodeError as error:
        print(f"1 error(s):\n1. the file is not valid JSON: {error}")
        return 1
    cid = path.name.removesuffix(".json")
    pages, expected = load_chunk(work, cid)
    return validate_chunk(data, pages, expected, cid).emit()


def cmd_check_source(args):
    work, path = Path(args.work), Path(args.path)
    try:
        data = load_json(path)
    except json.JSONDecodeError as error:
        print(f"1 error(s):\n1. the file is not valid JSON: {error}")
        return 1
    key = path.name.split(".")[0]
    ident = work / "out" / f"{key}.ident.json"
    ident_id = load_json(ident).get("source_id") if ident.exists() else None
    return validate_source(data, file_pages(work, key), ident_id, key).emit()


# ---------------------------------------------------------------- the id <-> file map

def map_path(references=None):
    return references_dir(references) / MAP_NAME


def seed_from_files_md(work):
    """Entries of the earlier untracked map work/refs/FILES.md of the main checkout, if any."""
    common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
                            cwd=ROOT, capture_output=True, text=True)
    candidates = [ROOT / "work/refs/FILES.md"]
    if common.returncode == 0:
        candidates.append(Path(common.stdout.strip()).parent / "work/refs/FILES.md")
    files = {}
    if (work / "files.json").exists():
        files = {r["name"]: r for r in load_json(work / "files.json")["files"]}
    seeded = {}
    for path in candidates:
        if not path.exists():
            continue
        for line in path.read_text(encoding="utf-8").splitlines():
            cells = [c.strip().strip("`") for c in line.strip().strip("|").split("|")]
            if len(cells) != 3 or not cells[2] or cells[0] in ("source id", "---"):
                continue
            sid = cells[0].split()[0]
            if not KEBAB.match(sid) or "not used" in cells[0]:
                continue
            rec = files.get(cells[2], {})
            entry = seeded.setdefault(sid, dict(file=cells[2], format=rec.get("format"),
                                                pages=rec.get("pages"), sha256=rec.get("sha256"),
                                                other_copies=[]))
            if entry["file"] != cells[2] and cells[2] not in entry["other_copies"]:
                entry["other_copies"].append(cells[2])
        break
    return seeded


def load_map(path, work=None):
    if path.exists():
        return load_json(path)
    return seed_from_files_md(work) if work else {}


def cmd_seed_map(args):
    path = Path(args.map) if args.map else map_path(args.references)
    current = load_map(path, Path(args.work))
    for sid, entry in seed_from_files_md(Path(args.work)).items():
        current.setdefault(sid, entry)
    write_json(path, dict(sorted(current.items())))
    print(f"{len(current)} ids -> {path}")


def cmd_path(args):
    path = Path(args.map) if args.map else map_path(args.references)
    entry = load_map(path).get(args.source_id)
    if not entry:
        die(f"{args.source_id}: not in {path}")
    print(path.parent / entry["file"])
    if args.all:
        for other in entry.get("other_copies", []):
            print(path.parent / other)
    return 0


def resolve_key(work, name, references=None):
    """A file key, given a key or a source id (resolved through the id <-> file map)."""
    if re.fullmatch(r"f[0-9a-f]{8}", name):
        return name
    try:
        entry = load_map(map_path(references)).get(name)
    except SystemExit:
        entry = None
    if entry and entry.get("sha256"):
        return "f" + entry["sha256"][:8]
    for path in (work / "out").glob("*.ident.json"):
        if load_json(path).get("source_id") == name:
            return path.name.split(".")[0]
    die(f"{name}: neither a file key nor a known source id")


# ---------------------------------------------------------------- outline

def plan_chunks(work, key):
    plan = work / "plan.json"
    if plan.exists():
        for entry in load_json(plan)["files"]:
            if entry["key"] == key:
                return [(c["id"], c["first"], c["last"]) for c in entry["chunks"]]
    chunks = []
    for path in sorted((work / "chunks" / key).glob(f"{key}-c*.txt")):
        pages = chunk_pages(path.read_text(encoding="utf-8"))
        chunks.append((path.stem, min(pages), max(pages)))
    return chunks


def outline_text(work, key, limits):
    sum_len, max_heads, conv_len = limits
    out = work / "out"
    lines = []
    ident = out / f"{key}.ident.json"
    if ident.exists():
        d = load_json(ident)
        lines.append(f"# {d.get('source_id')}: {d.get('title')} ({'; '.join(d.get('authors') or [])}, "
                     f"{d.get('year')}), {d.get('kind')}")
        lines.append(f"subject: {d.get('subject')}")
        for field in ("edition_note", "page_offset_note", "notes"):
            if d.get(field):
                lines.append(f"{field}: {d[field]}")
    else:
        lines.append(f"# {key}: no identification file")

    def cut(text, n):
        if n is None or len(text) <= n:
            return text
        return text[:max(0, n - 1)].rstrip() + "…"
    for cid, first, last in plan_chunks(work, key):
        path = out / f"{cid}.json"
        if not path.exists():
            lines.append(f"\n## {cid} PDF {first}-{last}: MISSING OUTPUT")
            continue
        d = load_json(path)
        counts = Counter(i.get("kind") for i in d.get("items", []) if isinstance(i, dict))
        lines.append(f"\n## {cid} PDF {first}-{last} [{d.get('text_quality')}] "
                     + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
        if sum_len != 0:
            lines.append(cut(d.get("summary", ""), sum_len))
        heads = d.get("headings", [])
        shown = heads if max_heads is None else heads[:max_heads]
        for h in shown:
            lines.append(f"  {'  ' * (h.get('level', 1) - 1)}{h.get('number', '')} {h.get('title', '')} "
                         f"(PDF {h.get('pdf_page')}, p. {h.get('printed_page') or '?'})")
        if len(shown) < len(heads):
            lines.append(f"  … {len(heads) - len(shown)} more headings")
        if conv_len != 0:
            for c in d.get("conventions", []):
                lines.append(f"  convention (PDF {c.get('pdf_page')}): {cut(c.get('text', ''), conv_len)}")
    return "\n".join(lines) + "\n"


def cmd_outline(args):
    work = Path(args.work)
    for limits in [(None, None, None), (240, 16, 160), (160, 8, 100), (100, 4, 60), (60, 2, 0), (0, 1, 0), (0, 0, 0)]:
        text = outline_text(work, resolve_key(work, args.key), limits)
        if len(text) <= OUTLINE_CHARS:
            break
    sys.stdout.write(text)


# ---------------------------------------------------------------- assemble

def repair_thousands(rows, tolerance=3):
    """Restore a dropped leading digit: printed pages read as 138 where the book has 1138.

    ``rows`` are dicts with ``pdf_page`` and ``printed_page``, in any order. Walking the observations in page
    order with the offset (printed - pdf) of the previous one, a printed number whose offset jumps but would sit
    within ``tolerance`` of the previous offset after adding 1000 is repaired in place. Returns the number of
    rows changed."""
    obs = sorted((r for r in rows if type(r.get("pdf_page")) is int and isinstance(r.get("printed_page"), str)
                  and r["printed_page"].strip().isdigit()), key=lambda r: r["pdf_page"])
    previous, changed = None, 0
    for row in obs:
        value = int(row["printed_page"])
        k = value - row["pdf_page"]
        if previous is not None and abs(k - previous) > tolerance and abs(k + 1000 - previous) <= tolerance:
            row["printed_page"] = str(value + 1000)
            k += 1000
            changed += 1
        previous = k
    return changed


def vote_offsets(pairs, pages=None, noise_span=2):
    """Non-empty, non-overlapping ranges of printed = pdf + k from (pdf_page, printed_page) observations.

    Each page takes the offset most observations on it agree on. A stretch of at most ``noise_span`` pages (or
    one with a single vote) whose two neighbours share one offset is noise and is absorbed by them."""
    votes = defaultdict(Counter)
    for p, s in pairs:
        if isinstance(s, str) and s.strip().isdigit() and type(p) is int:
            votes[p][int(s) - p] += 1
    runs = []
    for pdf in sorted(votes):
        k, n = max(votes[pdf].items(), key=lambda kv: (kv[1], -abs(kv[0])))
        if runs and runs[-1]["offset"] == k:
            runs[-1]["last_pdf"], runs[-1]["votes"] = pdf, runs[-1]["votes"] + n
        else:
            runs.append(dict(first_pdf=pdf, last_pdf=pdf, offset=k, votes=n))
    changed = True
    while changed:
        changed = False
        for i in range(1, len(runs) - 1):
            run = runs[i]
            span = run["last_pdf"] - run["first_pdf"] + 1
            if runs[i - 1]["offset"] == runs[i + 1]["offset"] and (span <= noise_span or run["votes"] <= 1):
                runs[i - 1]["last_pdf"] = runs[i + 1]["last_pdf"]
                runs[i - 1]["votes"] += runs[i + 1]["votes"]
                del runs[i:i + 2]
                changed = True
                break
    if len(runs) > 1:
        runs = [r for r in runs if r["votes"] > 1] or runs
    merged = []
    for r in runs:
        if merged and merged[-1]["offset"] == r["offset"]:
            merged[-1]["last_pdf"], merged[-1]["votes"] = r["last_pdf"], merged[-1]["votes"] + r["votes"]
        else:
            merged.append(dict(r))
    for here, after in zip(merged, merged[1:]):
        here["last_pdf"] = after["first_pdf"] - 1
    if merged and pages and pages >= merged[-1]["first_pdf"]:
        merged[-1]["last_pdf"] = pages
    return merged


def offset_at(ranges, pdf):
    for r in ranges:
        if r["first_pdf"] <= pdf <= r["last_pdf"]:
            return r["offset"]
    return None


def cmd_assemble(args):
    work = Path(args.work)
    target = Path(args.out) if args.out else INDEX
    out = work / "out"
    files = {r["key"]: r for r in load_json(work / "files.json")["files"] if not r["skip"]}
    by_source, problems = defaultdict(list), []
    for key, rec in sorted(files.items()):
        path = out / f"{key}.ident.json"
        if not path.exists():
            problems.append(f"{key}: no identification output; not assembled")
            continue
        ident = load_json(path)
        by_source[ident["source_id"]].append((rec, ident))
    sources_dir = target / "sources"
    sources_dir.mkdir(parents=True, exist_ok=True)
    written, coverage = set(), []
    for sid, candidates in sorted(by_source.items()):
        candidates.sort(key=lambda c: -(c[0]["pages"] or 0))
        rec, ident = candidates[0]
        for other, _ in candidates[1:]:
            problems.append(f"{other['key']} also resolves to {sid}; kept {rec['key']} (more pages)")
        key = rec["key"]
        caveats, headings, conventions, items, qualities = [], [], [], [], Counter()
        missing = []
        chunk_list = plan_chunks(work, key)
        for cid, first, last in chunk_list:
            path = out / f"{cid}.json"
            if not path.exists():
                missing.append(f"{first}-{last}")
                problems.append(f"{cid} (PDF {first}-{last}) of {sid}: no chunk output")
                continue
            d = load_json(path)
            qualities[d.get("text_quality", "unknown")] += 1
            headings += d.get("headings", [])
            conventions += d.get("conventions", [])
            items += d.get("items", [])
        if missing:
            unit = "e-book units" if rec["mode"] == "units" else "PDF pages"
            caveats.append(f"not indexed: {unit} " + ", ".join(missing))
        if not chunk_list:
            caveats.append("no chunks were planned for this source")
        source_path = out / f"{key}.source.json"
        synth = load_json(source_path) if source_path.exists() else {}
        if not synth:
            problems.append(f"{sid}: no synthesis output")
            caveats.append("no source overview was synthesised")
        units = rec["mode"] == "units"
        if not units:
            repaired = repair_thousands(items + headings)
            if repaired:
                caveats.append(f"printed pages of {repaired} entries were restored by adding 1000 (a leading digit "
                               "had been dropped in the reading)")
                problems.append(f"{sid}: {repaired} printed pages repaired by +1000")
        pairs = [(i.get("pdf_page"), i.get("printed_page")) for i in items + headings]
        ranges = [] if units else vote_offsets(pairs, rec["pages"])
        headings.sort(key=lambda h: h.get("pdf_page", 0))
        records, per_page = [], Counter()
        ordered = sorted(enumerate(items), key=lambda x: (x[1].get("pdf_page", 0), x[0]))
        hpos = 0
        current = ""
        for _, item in ordered:
            page = item["pdf_page"]
            while hpos < len(headings) and headings[hpos].get("pdf_page", 0) <= page:
                h = headings[hpos]
                current = f"{h.get('number', '')} {h.get('title', '')}".strip()
                hpos += 1
            per_page[page] += 1
            printed, inferred = item.get("printed_page", ""), False
            if not printed and not units:
                k = offset_at(ranges, page)
                if k is not None and page + k > 0:
                    printed, inferred = str(page + k), True
            record = dict(id=f"{sid}:{page}:{per_page[page]}", source_id=sid, kind=item["kind"],
                          label=item.get("label", ""), name=item.get("name", ""), pdf_page=page,
                          printed_page=printed)
            if inferred:
                record["printed_page_inferred"] = True
            record.update(section=current, summary=item.get("summary", ""), quote=item.get("quote", ""),
                          keywords=item.get("keywords", []))
            records.append(record)
        counts = Counter(r["kind"] for r in records)
        quality = ", ".join(f"{q} {qualities[q]}" for q in (*QUALITIES, "unknown") if qualities[q])
        units_list = load_json(work / "text" / key / "units.json") if units else None
        source = dict(
            source_id=sid, existing_id=ident.get("existing_id"), title=ident.get("title"),
            authors=ident.get("authors"), year=ident.get("year"), kind=ident.get("kind"),
            edition_note=ident.get("edition_note", ""), subject=ident.get("subject", ""),
            file_key=key, pages=rec["pages"], page_unit="epub-unit" if units else "pdf-page",
            text_source={"layer": "text layer", "ocr": "OCR", "cache": "earlier OCR",
                         "units": "e-book sections"}[rec["mode"]],
            text_quality=quality, toc_pages=ident.get("toc_pages", []),
            page_offset_note=ident.get("page_offset_note", ""), page_offsets=ranges,
            overview=synth.get("overview", ""), structure=synth.get("structure", []),
            conventions=synth.get("conventions", []),
            local_conventions=sorted(conventions, key=lambda c: c.get("pdf_page", 0)),
            topics=synth.get("topics", []), caveats=synth.get("caveats", []) + caveats,
            notes=ident.get("notes", ""), item_counts=dict(sorted(counts.items())),
            headings=[{k: h.get(k) for k in ("level", "number", "title", "pdf_page", "printed_page")}
                      for h in headings])
        if units_list:
            source["units"] = [dict(unit=u["unit"], name=u["name"]) for u in units_list]
        write_json(sources_dir / f"{sid}.json", source)
        (sources_dir / f"{sid}.items.jsonl").write_text(
            "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in records), encoding="utf-8")
        written |= {f"{sid}.json", f"{sid}.items.jsonl"}
        coverage.append((sid, ident.get("title", ""), ident.get("kind", ""), rec["pages"], counts, quality))
    for stale in sources_dir.iterdir():
        if stale.name not in written:
            stale.unlink()
            problems.append(f"removed stale {stale.name}")
    readme = target / "README.md"
    table = coverage_table(coverage)
    text = readme.read_text(encoding="utf-8") if readme.exists() else \
        f"# Reference index\n\n{COVERAGE_START}\n{COVERAGE_END}\n"
    if COVERAGE_START in text and COVERAGE_END in text:
        head, rest = text.split(COVERAGE_START, 1)
        text = head + COVERAGE_START + "\n" + table + COVERAGE_END + rest.split(COVERAGE_END, 1)[1]
        readme.write_text(text, encoding="utf-8")
    else:
        problems.append("README has no coverage markers; table not written")
    copies = defaultdict(list)
    for rec in load_json(work / "files.json")["files"]:
        match = re.match(r"exact duplicate of (f[0-9a-f]{8})", rec["skip"] or "")
        target_key = match.group(1) if match else rec.get("copy_of")
        if target_key:
            copies[target_key].append(rec["name"])
    path = Path(args.map) if args.map else map_path(args.references)
    current = load_map(path, work)
    for sid, candidates in sorted(by_source.items()):
        rec = candidates[0][0]
        entry = current.get(sid, {})
        others = set(entry.get("other_copies", [])) | set(copies[rec["key"]])
        for other, _ in candidates[1:]:
            others |= {other["name"], *copies[other["key"]]}
        if entry.get("file") and entry["file"] != rec["name"]:
            others.add(entry["file"])
        others.discard(rec["name"])
        current[sid] = dict(file=rec["name"], format=rec["format"], pages=rec["pages"],
                            sha256=rec["sha256"], other_copies=sorted(others))
    write_json(path, dict(sorted(current.items())))
    known = bibliography_ids(SOURCES_YAML.read_text(encoding="utf-8"))
    entries = []
    for sid, candidates in sorted(by_source.items()):
        ident = candidates[0][1]
        if sid in known:
            continue
        entry = dict(id=sid, kind="reference", authors=ident.get("authors") or [],
                     title=ident.get("title"), edition=ident.get("edition"), year=ident.get("year"),
                     publisher=ident.get("publisher"), isbn=ident.get("isbn"))
        for field in ("journal", "volume", "pages"):
            if ident.get(field):
                entry[field] = ident[field]
        entry["notes"] = " ".join(x for x in (ident.get("edition_note", ""),
                                              "Catalogued for the reference index.") if x)
        entries.append(entry)
    (work / "new-bibliography-entries.yaml").write_text(
        "# Proposed entries for data/sources/index.yaml (ids not yet there); null = not read off\n"
        "# the title page. Review before pasting.\n"
        + (yaml.safe_dump(entries, sort_keys=False, allow_unicode=True, width=100) if entries else "[]\n"),
        encoding="utf-8")
    print(f"id <-> file map -> {path}; {len(entries)} new bibliography entries -> "
          f"{work / 'new-bibliography-entries.yaml'}")
    print(f"{len(written) // 2} sources -> {sources_dir}")
    for p in problems:
        print("note:", p)


def coverage_table(rows):
    kinds = ["definition", "theorem", "example", "construction", "problem"]
    lines = ["| source | title | kind | pages | items | " + " | ".join(kinds) + " | other | text quality (chunks) |",
             "|---" * (7 + len(kinds)) + "|"]
    for sid, title, kind, pages, counts, quality in rows:
        total = sum(counts.values())
        other = total - sum(counts[k] for k in kinds)
        lines.append(f"| `{sid}` | {' '.join(str(title).split()).replace('|', '/')} | {kind} | {pages} | {total} | "
                     + " | ".join(str(counts[k]) for k in kinds) + f" | {other} | {quality} |")
    if not rows:
        lines.append("| (none yet) |" + " |" * (6 + len(kinds)))
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------- check / find / stats

PLAIN_STEM = re.compile(r"[a-z]+([ -][a-z]+)*")
FILE_EXTENSION = re.compile(r"\.(pdf|epub|djvu|djv|txt|zip|ps|mobi|html?|tex|gz)$")


def local_names(work, index=None):
    """Lower-cased local file names (and distinctive stems) of the copies, from files.json."""
    path = work / "files.json"
    if not path.exists():
        return []
    ids = set()
    if SOURCES_YAML.exists():
        ids |= bibliography_ids(SOURCES_YAML.read_text(encoding="utf-8"))
    if index is not None and (Path(index) / "sources").exists():
        ids |= {p.name.split(".")[0] for p in (Path(index) / "sources").iterdir()}
    names = set()
    for rec in load_json(path)["files"]:
        name = rec.get("name") or Path(rec["path"]).name
        names.add(name.lower())
        stem = Path(name).stem
        # a stem of plain lowercase words (a title such as "general-topology") is ordinary prose, not a
        # distinctive name; any other stem (a digit, an upper-case letter, an underscore, punctuation) is kept
        if stem.lower() not in ids and len(stem) >= 6 and not PLAIN_STEM.fullmatch(stem):
            names.add(stem.lower())
    return sorted(names)


def longest_literal_pattern(literals):
    """A pattern matching, at each position, the longest of ``literals`` that starts there: what the
    alternation of the literals, longest first, matches. It is written as a trie (shared prefixes are
    factored out, and each optional continuation is greedy), so that a position is rejected on its first
    characters instead of after every literal has been tried; on the tracked index that is several times
    quicker than the plain alternation."""
    trie = {}
    for literal in literals:
        node = trie
        for ch in literal:
            node = node.setdefault(ch, {})
        node[""] = {}

    def emit(node):
        branches = [re.escape(ch) + emit(sub) for ch, sub in sorted(node.items()) if ch]
        if not branches:
            return ""
        if "" in node:  # a literal ends here: what follows is optional, and taken when it matches
            return "(?:" + "|".join(branches) + ")?"
        return branches[0] if len(branches) == 1 else "(?:" + "|".join(branches) + ")"

    return emit(trie)


def check_index(index, names):
    report = Report()
    sources_dir = index / "sources"
    # A name that merely occurs inside a source id (a stem such as "author-1951" in "author-1951-keyword") is
    # not a leak, so the ids are removed before the names are searched for.
    known = set()
    if sources_dir.exists():
        known |= {p.name.split(".")[0] for p in sources_dir.iterdir()}
    if SOURCES_YAML.exists():
        known |= bibliography_ids(SOURCES_YAML.read_text(encoding="utf-8"))
    try:
        from topology_by_example._query import (
            check_reference_index_jsonl as _native_check_jsonl,
            scan_reference_index_files as _native_scan_ref,
        )
    except ImportError:
        _native_scan_ref = None
        _native_check_jsonl = None
    all_files = [p for p in sorted(index.rglob("*")) if p.is_file()]
    if _native_scan_ref is not None and all_files:
        hits = _native_scan_ref(
            [str(p) for p in all_files],
            sorted(known),
            list(names),
            [sources_dir in p.parents for p in all_files],
        )
        for idx_i, leak_count, telltale_pats in hits:
            path = all_files[idx_i]
            for _ in range(leak_count):
                report.error(f"{path.relative_to(index)} contains the local file name of a reference copy; remove it")
            for pat in telltale_pats:
                report.error(f"{path.relative_to(index)} contains {pat!r}, which looks like a file name")
    else:
        id_pattern = re.compile(longest_literal_pattern(known)) if known else None
        for path in all_files:
            text = path.read_text(encoding="utf-8", errors="replace").lower()
            stripped = id_pattern.sub(" ", text) if id_pattern else text
            for name in names:
                # a full file name (with its extension) is a leak wherever it appears; a stem only outside ids
                if name in (text if FILE_EXTENSION.search(name) else stripped):
                    report.error(f"{path.relative_to(index)} contains the local file name of a reference copy; remove it")
            if sources_dir in path.parents:
                for pattern in TELLTALES:
                    if pattern.search(stripped):
                        report.error(f"{path.relative_to(index)} contains {pattern.pattern!r}, which looks like a file name")
    if not sources_dir.exists():
        return report
    jsonl_specs = []
    for path in sorted(sources_dir.glob("*.json")):
        sid = path.stem
        try:
            src = load_json(path)
        except json.JSONDecodeError as error:
            report.error(f"{path.name}: invalid JSON ({error})")
            continue
        if src.get("source_id") != sid or not KEBAB.match(sid):
            report.error(f"{path.name}: source_id must equal the file stem and be kebab-case")
        for field in ("title", "kind", "overview", "pages", "structure", "caveats"):
            if field not in src:
                report.error(f"{path.name}: missing {field}")
        pages = src.get("pages") or 0
        items_path = sources_dir / f"{sid}.items.jsonl"
        if not items_path.exists():
            report.error(f"{path.name}: no {items_path.name}")
            continue
        jsonl_specs.append((sid, str(items_path), int(pages)))
    if _native_check_jsonl is not None and jsonl_specs:
        native_errs, quote_checks = _native_check_jsonl(
            jsonl_specs, list(ITEM_KINDS), QUOTE_WORDS, SUMMARY_WORDS
        )
        for msg in native_errs:
            report.error(msg)
        for where, quote in quote_checks:
            if len(sentences(quote)) > 1:
                report.error(f"{where}: quote must be one sentence of at most {QUOTE_WORDS} words")
    else:
        ids = set()
        for sid, items_path_str, pages in jsonl_specs:
            items_path = Path(items_path_str)
            iid_re = re.compile(rf"{re.escape(sid)}:\d+:\d+")
            for n, line in enumerate(items_path.read_text(encoding="utf-8").splitlines(), 1):
                where = f"{items_path.name}:{n}"
                try:
                    item = json.loads(line)
                except json.JSONDecodeError:
                    report.error(f"{where}: invalid JSON")
                    continue
                iid = item.get("id", "")
                if iid in ids:
                    report.error(f"{where}: duplicate id {iid}")
                ids.add(iid)
                if not iid_re.fullmatch(iid) or item.get("source_id") != sid:
                    report.error(f"{where}: id must be {sid}:<pdf_page>:<n> and source_id {sid}")
                if item.get("kind") not in ITEM_KINDS:
                    report.error(f"{where}: invalid kind {item.get('kind')!r}")
                page = item.get("pdf_page")
                if type(page) is not int or not 1 <= page <= pages:
                    report.error(f"{where}: pdf_page {page!r} outside 1-{pages}")
                quote = item.get("quote", "")
                if not isinstance(quote, str) or len(words(quote)) > QUOTE_WORDS or len(sentences(quote)) > 1:
                    report.error(f"{where}: quote must be one sentence of at most {QUOTE_WORDS} words")
                summary = item.get("summary")
                if not isinstance(summary, str) or not summary.strip() or len(words(summary)) > SUMMARY_WORDS:
                    report.error(f"{where}: summary must be non-empty, at most {SUMMARY_WORDS} words")
    for path in sorted(sources_dir.glob("*.items.jsonl")):
        if not (sources_dir / (path.name.removesuffix(".items.jsonl") + ".json")).exists():
            report.error(f"{path.name}: no matching source file")
    return report


def cmd_check(args):
    report = check_index(Path(args.index), local_names(Path(args.work), args.index))
    keys = bibliography()
    for path in sorted((Path(args.index) / "sources").glob("*.json")):
        if path.stem not in keys:
            report.warn(f"{path.stem} is in neither data/sources/index.yaml nor an extra_refs.bib; "
                        "add a bibliography entry (assemble proposes one in new-bibliography-entries.yaml)")
    return report.emit()


def load_items(index):
    items = []
    for path in sorted((index / "sources").glob("*.items.jsonl")):
        items += [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line]
    return items


def cmd_find(args):
    items = load_items(Path(args.index))
    terms = [t.lower() for t in (args.text or "").split()]
    want = label_key(args.label) if args.label else None
    hits = []
    for item in items:
        if args.kind and item["kind"] != args.kind or args.source and item["source_id"] != args.source:
            continue
        if args.label and want != label_key(item.get("label", ""), item["kind"]) \
                and args.label.lower() not in item.get("label", "").lower():
            continue
        hay = " ".join([item.get("label", ""), item.get("name", ""), item.get("section", ""),
                        item.get("summary", ""), item.get("quote", ""), " ".join(item.get("keywords", []))]).lower()
        if all(t in hay for t in terms):
            hits.append(item)
    hits = hits[:args.limit]
    units = {p.stem for p in (Path(args.index) / "sources").glob("*.json")
             if load_json(p).get("page_unit") == "epub-unit"}
    if args.format == "json":
        print(json.dumps(hits, ensure_ascii=False, indent=1))
        return 0
    for h in hits:
        page = f"p. {h['printed_page']}{'?' if h.get('printed_page_inferred') else ''}" if h.get("printed_page") else "p. ?"
        title = " — ".join(x for x in (h.get("label"), h.get("name")) if x)
        where = "unit" if h["source_id"] in units else "PDF"
        print(f"{h['source_id']} {page} ({where} {h['pdf_page']}) {h['kind']}: {title}\n    {h['summary']}")
        if h.get("quote"):
            print(f"    “{h['quote']}”")
    print(f"{len(hits)} match(es)")
    return 0


def cmd_stats(args):
    index = Path(args.index)
    total = Counter()
    for path in sorted((index / "sources").glob("*.json")):
        src = load_json(path)
        counts = Counter(src.get("item_counts", {}))
        total += counts
        print(f"{src['source_id']}: {src.get('pages')} pages, {sum(counts.values())} items "
              f"({', '.join(f'{k} {v}' for k, v in sorted(counts.items()))})")
    print(f"total: {sum(total.values())} items ({', '.join(f'{k} {v}' for k, v in sorted(total.items()))})")
    return 0


# ---------------------------------------------------------------- main

def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--work", default=str(WORK), help="working directory (default work/reference-index)")
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("scan", help="inventory the reference collection into files.json")
    p.add_argument("--references")
    p.add_argument("--all-pages", action="store_true", help="also count pages of skipped documents")
    p.set_defaults(func=cmd_scan)
    p = sub.add_parser("extract", help="per-page text (text layer, OCR, or earlier cache)")
    p.add_argument("--only")
    p.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    p.set_defaults(func=cmd_extract)
    p = sub.add_parser("plan", help="chunks, label sidecars, known-sources.txt and plan.json")
    p.add_argument("--only")
    p.add_argument("--max-chunks-per-file", type=int)
    p.add_argument("-o", "--output")
    p.set_defaults(func=cmd_plan)
    for name, func in (("check-ident", cmd_check_ident), ("check-chunk", cmd_check_chunk),
                       ("check-source", cmd_check_source)):
        p = sub.add_parser(name, help=f"validate an agent's output file ({name[6:]})")
        p.add_argument("path")
        p.set_defaults(func=func)
    p = sub.add_parser("outline", help="digest of one file's chunk outputs")
    p.add_argument("key", help="file key or source id")
    p.set_defaults(func=cmd_outline)
    p = sub.add_parser("assemble", help="write the tracked index from the outputs")
    p.add_argument("--out", help=f"index directory (default {INDEX.relative_to(ROOT)})")
    p.add_argument("--references")
    p.add_argument("--map", help=f"id <-> file map (default <references>/{MAP_NAME})")
    p.set_defaults(func=cmd_assemble)
    p = sub.add_parser("path", help="print the local path of a source's copy")
    p.add_argument("source_id")
    p.add_argument("--all", action="store_true", help="also print other copies")
    p.add_argument("--references")
    p.add_argument("--map")
    p.set_defaults(func=cmd_path)
    p = sub.add_parser("seed-map", help=f"create or extend <references>/{MAP_NAME} from work/refs/FILES.md")
    p.add_argument("--references")
    p.add_argument("--map")
    p.set_defaults(func=cmd_seed_map)
    for name, func in (("check", cmd_check), ("stats", cmd_stats), ("find", cmd_find)):
        p = sub.add_parser(name)
        p.add_argument("--index", default=str(INDEX))
        p.set_defaults(func=func)
        if name == "find":
            p.add_argument("--text")
            p.add_argument("--kind", choices=sorted(ITEM_KINDS))
            p.add_argument("--source")
            p.add_argument("--label")
            p.add_argument("--format", choices=["text", "json"], default="text")
            p.add_argument("--limit", type=int, default=50)
    args = parser.parse_args(argv)
    return args.func(args) or 0


if __name__ == "__main__":
    sys.exit(main())
