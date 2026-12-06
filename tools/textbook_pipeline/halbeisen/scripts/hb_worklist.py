#!/usr/bin/env python3
"""Print the JSON `args` for a Halbeisen workflow launch (the coordinator passes it verbatim to Workflow).

  hb_worklist.py transcribe --chapter N [--mode light|full|forcing]   pages of chapter N not yet done for their mode
  hb_worklist.py transcribe --pages 97-112 [--mode …]                 (default mode: per chapter, hb_common)
  hb_worklist.py transcribe --chapters 4-6 | 4,7,9 [--mode …]         several chapters in one list
  hb_worklist.py segment --chapter N [--chunk 6]
  hb_worklist.py glossary --chapter N | --basic [--part-max 40]   a chapter with more than 35 definition ids gets
                                                      a "parts" list (split glossary, DECISIONS F2): [{k, title,
                                                      first, last, def_ids, pages, done}]; otherwise unchanged
  hb_worklist.py statements --chapter N [--ids a,b] [--sample-every 4]   IN_SCOPE non-definition items not yet
                                                      through the stage (args also carry the glossaries' dropped
                                                      conditions and the Opus sample rate)
  hb_worklist.py related --chapter N [--ids a,b] [--sample-every 2]      RR_IN_SCOPE items likewise
  hb_worklist.py proofs --chapter N [--ids a,b]       items whose Lean file still contains sorry
  hb_worklist.py finisher --mode triage|retry|finish|rewire --chapter N [--attempts 2] [--ids a,b]

Output options (all stages): --compact prints minimal JSON with no spaces and repeated keys replaced by arrays
(see COMPACT below; the workflow scripts accept both shapes); -o FILE writes the JSON to FILE and prints a one-line
summary instead.

COMPACT shapes (only top-level keys that repeat per item change; everything else is as in the plain shape):
  transcribe: "pages": [{page, printed, mode}]  ->  "p": [[page, "printed", "l"|"f"|"x"], ...]   (light|full|forcing)
  segment:    "chunks": [{k, first, last}]       ->  "ck": [[k, first, last], ...]
  statements, related, proofs, finisher: "items": [{...}]  ->  "it": [[id, pages, kind, proof_status, deferred_parts,
              labels, notes, converted], ...]   (fixed order; trailing fields that are absent are omitted;
              labels/notes only for finisher, converted only for finisher --mode rewire; an absent middle field is null)

Work that is already done is left out (each agent also re-checks its own output), so a relaunch after an
interruption only does what is missing. Add --all to include done work.
"""
from __future__ import annotations

import argparse
import collections
import json
import pathlib
import re
import sys

from hb_common import (BASIC_PAGES, CHAPTERS, DEF_KINDS, GLOSSARY_DEPS, HAL, HB, LT, PAGES, ROOT, STATUS,
                       TRANSCRIPTION, chapter_of_page, glossary_parts, id_hash, lean_rel, load_items, nn, read_json,
                       sorry_count, strip_comments, transcribe_mode)

REVIEW_FLAG_KINDS = {"hypothesis_added", "hypothesis_removed", "reading_choice", "suspected_erratum"}


def chapter_pages(ch: int) -> list[int]:
    a, b, _ = CHAPTERS[ch]
    return list(range(a, b + 1))


def transcribed(p: int, mode: str = "full") -> bool:
    """Done for its mode: light needs the transcriber's marker; full and forcing need the final decoration marker."""
    f = TRANSCRIPTION / f"p{p:03d}.md"
    if not f.exists():
        return False
    text = f.read_text()
    if text.rstrip().endswith("<!-- decorations checked -->"):
        return True
    return mode == "light" and "<!-- transcribed -->" in text


def printed_pages() -> dict[int, str]:
    out = {}
    f = PAGES / "page-map.tsv"
    if f.exists():
        for line in f.read_text().splitlines()[1:]:
            cols = line.split("\t")
            if len(cols) >= 2 and cols[0].startswith("p"):
                out[int(cols[0][1:])] = cols[1].strip()
    return out


def dropped_conditions(modules: list[str]) -> list[dict]:
    """The glossaries' machine-readable lists of conditions a notion drops (glossary/<x>.dropped.json)."""
    out = []
    for m in modules:
        stem = m.split(".")[-1].lower()
        f = HB / "glossary" / f"{stem}.dropped.json"
        if stem.startswith("ch") and list((HAL / "Glossary" / stem.capitalize()).glob("Part*.lean")):
            import hb_glossary    # split glossary: the combined doc and dropped list must be current
            try:
                stale = [p for p, t in hb_glossary.combined(int(stem[2:]), hb_glossary.chapter_parts(int(stem[2:]))).items()
                         if not p.exists() or p.read_text() != t]
            except FileNotFoundError as e:
                stale = [f"missing {e}"]
            if stale:
                print(f"warning: split glossary {m} is not combined or is stale ({stale[0]}): run "
                      f"scripts/hb_glossary.py combine --chapter {int(stem[2:])}", file=sys.stderr)
        data = read_json(f)
        if data is None:
            print(f"warning: {f.relative_to(HB)} missing: the glossary review of {m} must write it "
                  f"(DECISIONS S7); translators will see no dropped conditions for it", file=sys.stderr)
            continue
        out += [{**n, "glossary": m} for n in data.get("notions", [])]
    return out


def glossary_modules(ch: int) -> list[str]:
    """Every glossary module chapter `ch` builds on (transitively), its own module last."""
    seen: list[int] = []
    def visit(c: int) -> None:
        for d in GLOSSARY_DEPS.get(c, []):
            if d not in seen:
                visit(d)
                seen.append(d)
    visit(ch)
    return ["Halbeisen.Glossary.Basic"] + [f"Halbeisen.Glossary.Ch{nn(d)}" for d in seen] + [f"Halbeisen.Glossary.Ch{nn(ch)}"]


ITEM_FIELDS = ["id", "pages", "kind", "proof_status", "deferred_parts", "labels", "notes", "converted"]
MODE_CODE = {"light": "l", "full": "f", "forcing": "x"}
MODE_NAME = {v: k for k, v in MODE_CODE.items()}


def compact_item(e: dict) -> list:
    row = [e.get(k) for k in ITEM_FIELDS]
    while len(row) > 5 and row[-1] is None:
        row.pop()
    return row


def compactify(out: dict) -> dict:
    """The --compact shape of a work-list (documented in the module docstring)."""
    out = dict(out)
    if "pages" in out and out.get("pages") and isinstance(out["pages"][0], dict):
        out["p"] = [[x["page"], x["printed"], MODE_CODE[x["mode"]]] for x in out.pop("pages")]
    if "chunks" in out:
        out["ck"] = [[c["k"], c["first"], c["last"]] for c in out.pop("chunks")]
    if "items" in out:
        out["it"] = [compact_item(e) for e in out.pop("items")]
    return out


def item_entry(it: dict) -> dict:
    return {"id": it["id"], "pages": it.get("pages", []), "kind": it.get("kind"),
            "proof_status": it.get("proof_status"), "deferred_parts": len(it.get("deferred_parts") or [])}


def needs_review(it_id: str, tr: dict, cmp_: dict | None, fix: dict | None, sample_every: int) -> bool:
    """Mirror of reviewReasons in pipeline/workflows/statements.js (DECISIONS S8)."""
    if not tr.get("compiles") or fix is not None:
        return True
    if cmp_ is not None and (not cmp_.get("faithful") or cmp_.get("confident") is False):
        return True
    kinds = {f.get("kind") for f in tr.get("flags") or [] if isinstance(f, dict)}
    if kinds & REVIEW_FLAG_KINDS:
        return True
    return sample_every > 0 and id_hash(it_id) % sample_every == 0


def stage_done_statements(it: dict, sample_every: int) -> bool:
    d = STATUS / "statements" / it["id"]
    tr, cmp_, fix, rv = (read_json(d / f"{s}.json") for s in ("translate", "compare", "fix", "review"))
    if not tr:
        return False
    if tr.get("status") == "no_claim":
        return True
    if rv:
        return True
    if cmp_ is None:
        return False
    return not needs_review(it["id"], tr, cmp_, fix, sample_every)


def has_theorem(path) -> bool:
    return bool(re.search(r"^\s*(?:private\s+)?(?:theorem|lemma)\s", strip_comments(path.read_text()), re.M))


def latest_proof_status(iid: str) -> dict | None:
    d = STATUS / "proofs" / iid
    for s in ("rewire-review", "finish4", "finish3", "finish2", "finish1", "retry", "retry-after-triage", "r3", "r2", "r1"):
        r = read_json(d / f"{s}.json")
        if r is not None:
            return {"stage": s, **r}
    return None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("stage", choices=["transcribe", "segment", "glossary", "statements", "related", "proofs", "finisher"])
    ap.add_argument("--chapter", type=int)
    ap.add_argument("--chapters", help="transcribe: chapters, e.g. 4-6 or 4,7,9-10")
    ap.add_argument("--compact", action="store_true", help="minimal JSON, items as arrays (see the module docstring)")
    ap.add_argument("-o", "--output", help="write the JSON to this file; print a one-line summary instead")
    ap.add_argument("--basic", action="store_true")
    ap.add_argument("--pages")
    ap.add_argument("--chunk", type=int, default=6)
    ap.add_argument("--sample-every", type=int, help="statements/related: Opus samples 1 in N unflagged items (default 4 / 2; 0 = none)")
    ap.add_argument("--ids")
    ap.add_argument("--mode", choices=["triage", "retry", "finish", "rewire", "light", "full", "forcing"],
                    help="finisher: triage|retry|finish|rewire; transcribe: light|full|forcing (overrides the chapter default)")
    ap.add_argument("--attempts", type=int, default=2)
    ap.add_argument("--part-max", type=int, help="glossary: largest part of a split glossary (default "
                    "hb_common.GLOSSARY_PART_MAX); chapters with at most GLOSSARY_SPLIT_ABOVE ids are never split")
    ap.add_argument("--all", action="store_true")
    a = ap.parse_args()
    a.tmode = a.mode if a.mode in ("light", "full", "forcing") else None
    if a.stage == "transcribe" and a.mode and not a.tmode:
        ap.error("transcribe --mode is light, full or forcing")
    if a.chapters and a.stage != "transcribe":
        ap.error("--chapters is for transcribe only")
    if a.stage == "transcribe" and not (a.chapter or a.pages or a.chapters):
        ap.error("transcribe needs --chapter, --chapters or --pages")
    if a.stage == "finisher" and a.tmode:
        ap.error("finisher --mode is triage, retry, finish or rewire")
    root = str(ROOT)
    ids = set(a.ids.split(",")) if a.ids else None
    ch = a.chapter
    title = CHAPTERS[ch][2] if ch else None
    out: dict

    if a.stage == "transcribe":
        if a.pages:   # e.g. "97-112,54-58,67"
            pages = []
            for part in a.pages.split(","):
                x, _, y = part.partition("-")
                pages += list(range(int(x), int(y or x) + 1))
        elif a.chapters:
            chs = []
            for part in a.chapters.split(","):
                x, _, y = part.partition("-")
                chs += list(range(int(x), int(y or x) + 1))
            bad = [c for c in chs if c not in CHAPTERS]
            if bad:
                ap.error(f"unknown chapter(s) {bad}")
            pages = [p for c in chs for p in chapter_pages(c)]
        else:
            pages = chapter_pages(ch)
        printed = printed_pages()
        sel = []
        for p in pages:
            mode = a.tmode or (transcribe_mode(chapter_of_page(p)) if 19 <= p <= 618 else "full")
            if a.all or not transcribed(p, mode):
                sel.append({"page": p, "printed": printed.get(p, ""), "mode": mode})
        out = {"root": root, "pages": sel}

    elif a.stage == "segment":
        first, last, _ = CHAPTERS[ch]
        chunks, k, p = [], 1, first
        while p <= last:
            chunks.append({"k": k, "first": p, "last": min(p + a.chunk - 1, last)})
            p += a.chunk
            k += 1
        prev = [it.get("rr_number") for c in range(1, ch) for it in load_items(c) if it.get("kind") == "related_result"]
        rr_first = (max(prev) + 1) if prev else (0 if ch == 4 else None)
        untranscribed = [p for p in range(first, last + 1) if not transcribed(p, transcribe_mode(ch))]
        if untranscribed:
            print(f"warning: pages not fully transcribed: {untranscribed}", file=sys.stderr)
        out = {"root": root, "chapter": ch, "title": title, "first": first, "last": last, "chunks": chunks, "rr_first": rr_first}

    elif a.stage == "glossary":
        if a.basic:
            out = {"root": root, "chapter": "basic", "title": "standing notation", "deps": [], "def_ids": [], "pages": BASIC_PAGES}
        else:
            items = load_items(ch)
            defs = [it for it in items if it.get("kind") in DEF_KINDS and it.get("class") == "IN_SCOPE"]
            deps = glossary_modules(ch)[:-1]
            pages = sorted({p for it in defs for p in it.get("pages", [])})
            out = {"root": root, "chapter": ch, "title": title, "deps": deps, "def_ids": [it["id"] for it in defs], "pages": pages}
            parts = glossary_parts(ch, defs, a.part_max)
            if parts:     # split glossary (DECISIONS F2): only then is the key present, so small chapters are unchanged
                for p in parts:
                    stem = STATUS / "glossary" / f"ch{nn(ch)}.part{p['k']}"
                    lean = HAL / "Glossary" / f"Ch{nn(ch)}" / f"Part{p['k']}.lean"
                    p["done"] = lean.exists() and (HB / "glossary" / f"ch{nn(ch)}.part{p['k']}.md").exists() and \
                        read_json(stem.with_name(stem.name + ".json")) is not None and \
                        (read_json(stem.with_name(stem.name + ".review.json")) or {}).get("verdict") in ("ok", "fixed")
                    if a.all:
                        p["done"] = False
                out["parts"] = parts
                if all(p["done"] for p in parts):
                    print(f"glossary ch{nn(ch)}: all {len(parts)} parts done; run scripts/hb_glossary.py combine "
                          f"--chapter {ch} and scripts/hb_wire.py", file=sys.stderr)

    elif a.stage in ("statements", "related"):
        want = "IN_SCOPE" if a.stage == "statements" else "RR_IN_SCOPE"
        items = [it for it in load_items(ch) if it.get("class") == want and it.get("kind") not in DEF_KINDS]
        sample_every = a.sample_every if a.sample_every is not None else (4 if a.stage == "statements" else 2)
        if ids:
            items = [it for it in items if it["id"] in ids]
        elif not a.all:
            items = [it for it in items if not stage_done_statements(it, sample_every)]
        mods = glossary_modules(ch)
        out = {"root": root, "chapter": ch, "title": title, "mode": "items" if a.stage == "statements" else "related",
               "glossary": mods, "dropped": dropped_conditions(mods), "sample_every": sample_every,
               "items": [item_entry(it) for it in items]}
        if getattr(a, "compact", False):
            # Compact work-lists are pasted by the coordinator: keep the (long) dropped list in a file.
            df = HB / "status" / "dropped" / f"ch{ch:02d}.json"
            df.parent.mkdir(parents=True, exist_ok=True)
            df.write_text(json.dumps(out.pop("dropped"), ensure_ascii=False, indent=1))
            out["dropped_file"] = str(df)

    elif a.stage == "proofs":
        sel = []
        for it in load_items(ch):
            rel = lean_rel(it["id"], ch)
            if it.get("class") != "IN_SCOPE" or not rel or (ids and it["id"] not in ids):
                continue
            f = LT / rel
            if f.exists() and has_theorem(f) and (a.all or sorry_count(f) > 0):
                sel.append(item_entry(it))
        out = {"root": root, "chapter": ch, "title": title, "items": sel}

    else:  # finisher
        if not a.mode:
            ap.error("finisher needs --mode")
        sel = []
        for it in load_items(ch):
            rel = lean_rel(it["id"], ch)
            if not rel or (ids and it["id"] not in ids):
                continue
            f = LT / rel
            if not f.exists():
                continue
            st = latest_proof_status(it["id"]) or {}
            labels = st.get("labels") or []
            triaged = (STATUS / "proofs" / it["id"] / "triage.json").exists()
            open_ = sorry_count(f) > 0
            e = item_entry(it)
            if a.mode == "triage":
                if open_ and not triaged and any(l.get("label") in ("STATEMENT_SUSPECT", "PROOF_GAP") for l in labels):
                    sel.append({**e, "labels": labels, "notes": st.get("notes", "")})
            elif a.mode in ("retry", "finish"):
                if open_:
                    sel.append({**e, "notes": st.get("notes", ""), "labels": labels})
            elif a.mode == "rewire":
                converted = []
                for p in sorted((STATUS / "proofs").glob("*/finish*.json")):
                    converted += (read_json(p) or {}).get("converted") or []
                text = strip_comments(f.read_text())
                uses = [n for n in converted if re.search(r"(?<![\w.])" + re.escape(n.removeprefix("Halbeisen.Unproved.")) + r"\b", text)
                        and f"def Unproved.{n.removeprefix('Halbeisen.Unproved.')}" not in text]
                if uses:
                    sel.append({**e, "converted": uses})
        out = {"root": root, "chapter": ch, "title": title, "mode": a.mode, "attempts": a.attempts, "items": sel}

    if a.compact:
        out = compactify(out)
    text = json.dumps(out, ensure_ascii=False, separators=(",", ":") if a.compact else None)
    if a.output:
        pathlib.Path(a.output).write_text(text)
        n = len(out.get("pages") or out.get("p") or out.get("items") or out.get("it") or out.get("chunks") or out.get("ck") or [])
        modes = collections.Counter((x["mode"] if isinstance(x, dict) else MODE_NAME[x[2]]) for x in (out.get("pages") or out.get("p") or [])) \
            if a.stage == "transcribe" else {}
        print(f"wrote {a.output}: {n} entries, {len(text)} bytes" + (f", modes {dict(modes)}" if modes else ""))
    else:
        print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
