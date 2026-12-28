"""Loader, validator, and release-immutability checks for Topology by Example evaluations."""
from __future__ import annotations

import csv
import hashlib
import io
import json
import re
import subprocess
import sys
import tarfile
from dataclasses import dataclass
from pathlib import Path

from .yaml_load import safe_load_yaml

EVAL_SLUG_RE = re.compile(r"^[a-z0-9][a-z0-9-]*$")
SEMVER_RE = re.compile(r"^(\d+)\.(\d+)\.(\d+)$")
DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")


BUNDLE_FILES = frozenset({
    "CANARY.txt", "CITATION.bib", "LICENSE", "README.md", "manifest.json",
    "properties.json", "questions.csv", "questions.jsonl",
})


class EvaluationError(Exception):
    """Invalid evaluation metadata, missing/corrupt release tarball, or broken immutability."""


@dataclass(frozen=True)
class EvaluationRelease:
    version: str
    date: str
    summary: str
    tarball: str  # relative to dataset directory, e.g. releases/tbe-eval-frontier-questions-v1.0.0.tar.gz
    sha256: str
    size_bytes: int
    question_count: int
    tarball_src: Path | None
    tarball_href: str  # site-relative href, e.g. evaluations/frontier-questions/tbe-eval-frontier-questions-v1.0.0.tar.gz
    bib_href: str
    citation: str | None = None


@dataclass(frozen=True)
class EvaluationDataset:
    slug: str
    title: str
    short_title: str
    version: str
    date: str
    summary: str
    zero_shadow: bool
    canary_guid: str
    license: str
    schema_files: tuple[str, ...]
    versions: tuple[EvaluationRelease, ...]
    source_dir: Path
    page_md: Path

    @property
    def page_href(self) -> str:
        return f"evaluations/{self.slug}/index.html"

    @property
    def latest_release(self) -> EvaluationRelease:
        return self.versions[0]

    @property
    def tarball_href(self) -> str | None:
        rel = self.latest_release
        return rel.tarball_href if rel.tarball_src is not None else None

    @property
    def bib_href(self) -> str:
        return f"evaluations/{self.slug}/{self.slug}.bib"

    @property
    def bibtex_key(self) -> str:
        return f"tbe-eval-{self.slug}"

    def bibtex(
        self,
        *,
        version: str | None = None,
        date: str | None = None,
        site_url: str = "https://topologybyexample.com",
    ) -> str:
        ver = version or self.version
        # The versioned archive supplies the citation, including the exact
        # source revision. Only a draft without an archive needs a fallback.
        for release in self.versions:
            if release.version == ver and release.citation:
                return release.citation
        dt = date or self.date
        year = dt[:4]
        url = f"{site_url.rstrip('/')}/evaluations/{self.slug}/"
        return (
            f"@dataset{{{self.bibtex_key},\n"
            f"  title   = {{{{{self.title}}}}},\n"
            f"  author  = {{MacIver, David R. and Topology by Example contributors}},\n"
            f"  year    = {{{year}}},\n"
            f"  version = {{{ver}}},\n"
            f"  note    = {{Published {dt}; immutable release archive; Lean 4 verified library}},\n"
            f"  url     = {{{url}}}\n"
            f"}}\n"
        )


def parse_semver(version: str) -> tuple[int, int, int]:
    m = SEMVER_RE.fullmatch(str(version).strip())
    if not m:
        raise EvaluationError(f"Invalid semver version {version!r}; expected MAJOR.MINOR.PATCH")
    return int(m.group(1)), int(m.group(2)), int(m.group(3))


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def _text(value: object) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _strings(values: object) -> bool:
    return isinstance(values, list) and bool(values) and all(map(_text, values))


def _check_manifest(archive: Path, manifest: dict) -> None:
    """Match the exporter schema even when the checksums have been recomputed."""
    text = {"dataset_id", "slug", "version", "title", "kb_fingerprint"}
    revisions = {"git_commit", "mathlib_rev"}
    counts = {"question_count", "property_count"}
    if (set(manifest) != text | revisions | counts | {"pool_blake3", "zero_shadow", "files_sha256"}
            or not all(_text(manifest[k]) for k in text)
            or not all(re.fullmatch(r"[0-9a-fA-F]{40}", manifest[k]) for k in revisions)
            or not all(type(manifest[k]) is int and manifest[k] > 0 for k in counts)
            or not SHA256_RE.fullmatch(manifest["pool_blake3"])
            or type(manifest["zero_shadow"]) is not bool
            or not EVAL_SLUG_RE.fullmatch(manifest["slug"])
            or not SEMVER_RE.fullmatch(manifest["version"])):
        raise EvaluationError(f"{archive}: invalid release manifest or provenance")


def _check_glossary(archive: Path, props: list[dict], count: int) -> set[str]:
    fields = {"id", "name", "definition_prose", "lean_expr", "lean_pos", "lean_neg", "phrase_pos", "phrase_neg"}
    if not isinstance(props, list):
        raise EvaluationError(f"{archive}: expected a glossary array")
    for prop in props:
        if (set(prop) != fields | {"lean_modules"} or not all(_text(prop[k]) for k in fields)
                or not _strings(prop["lean_modules"])):
            raise EvaluationError(f"{archive}: invalid glossary entry")
    ids = {prop["id"] for prop in props}
    if len(ids) != len(props) or len(ids) != count:
        raise EvaluationError(f"{archive}: wrong number of distinct glossary entries")
    return ids


def read_bundle(archive: Path) -> tuple[dict, dict[str, bytes]]:
    """Read a standalone release without extracting any paths from the archive."""
    root = archive.name.removesuffix(".tar.gz")
    files = {}
    try:
        with tarfile.open(archive, "r:gz") as tf:
            for member in tf:
                name = member.name.removeprefix(root + "/")
                if (name not in BUNDLE_FILES or member.name != f"{root}/{name}"
                        or name in files or not member.isfile()):
                    raise EvaluationError(f"{archive}: unexpected member {member.name!r}")
                with tf.extractfile(member) as f:
                    files[name] = f.read()
        if files.keys() != BUNDLE_FILES:
            raise EvaluationError(f"{archive}: missing {sorted(BUNDLE_FILES - files.keys())}")
        manifest = json.loads(files["manifest.json"])
        _check_manifest(archive, manifest)
        expected = {
            name: hashlib.sha256(data).hexdigest()
            for name, data in files.items() if name != "manifest.json"
        }
        if manifest["files_sha256"] != expected:
            raise EvaluationError(f"{archive}: internal SHA-256 mismatch")
        if root != f"tbe-eval-{manifest['slug']}-v{manifest['version']}":
            raise EvaluationError(f"{archive}: wrong release name")
        ids = _check_glossary(archive, json.loads(files["properties.json"]), manifest["property_count"])
        used, seen = set(), set()
        table = csv.reader(io.StringIO(files["questions.csv"].decode(), newline=""), strict=True)
        if next(table, None) != ["id", "order_rank", "query", "statement_prose"]:
            raise EvaluationError(f"{archive}: invalid CSV header")
        count = manifest["question_count"]
        width = max(4, len(str(count)))
        for i, line in enumerate(files["questions.jsonl"].splitlines(), 1):
            row = json.loads(line)
            literals = row["literals"]
            if not _strings(literals):
                raise EvaluationError(f"{archive}: invalid signed properties at row {i}")
            query = "exists(x, " + " & ".join(f"{lit}(x)" for lit in literals) + ")"
            signed = frozenset(literals)
            names = {lit.removeprefix("~") for lit in literals}
            # Like the exporter, leave topics empty so annotation cannot leak into the draw.
            if (set(row) != {"id", "order_rank", "literals", "query", "statement_prose",
                            "lean_statement", "lean_imports", "topics"}
                    or type(row["order_rank"]) is not int or row["order_rank"] != i
                    or row["id"] != f"{manifest['dataset_id']}-{i:0{width}d}"
                    or not 2 <= len(literals) <= 6 or len(names) != len(literals)
                    or signed in seen or query != row["query"]
                    or not _text(row["statement_prose"]) or not _text(row["lean_statement"])
                    or not _strings(row["lean_imports"]) or row["topics"] != []
                    or next(table, None) != [row["id"], str(i), query, row["statement_prose"]]):
                raise EvaluationError(f"{archive}: bad question or inconsistent CSV at row {i}")
            seen.add(signed)
            used.update(names)
        if not seen or len(seen) != count or next(table, None) is not None or used != ids:
            raise EvaluationError(f"{archive}: question count, CSV length or property coverage mismatch")
        return manifest, files
    except (tarfile.TarError, OSError, EOFError, ValueError, KeyError, TypeError, AttributeError, csv.Error) as err:
        raise EvaluationError(f"{archive}: invalid release archive ({err})") from err


def discover_evaluations(evals_dir: Path, *, require_tarballs: bool = False) -> list[EvaluationDataset]:
    """Load and validate every ``evaluations/<slug>/dataset.yaml`` directory."""
    if not evals_dir.is_dir():
        return []
    datasets: list[EvaluationDataset] = []
    seen_slugs: set[str] = set()
    for child in sorted(evals_dir.iterdir()):
        if not child.is_dir():
            continue
        manifest = child / "dataset.yaml"
        if not manifest.is_file():
            continue
        data = safe_load_yaml(manifest.read_text(encoding="utf-8"))
        if not isinstance(data, dict):
            raise EvaluationError(f"{manifest}: expected YAML mapping")
        slug = str(data.get("slug") or child.name).strip()
        if not EVAL_SLUG_RE.fullmatch(slug):
            raise EvaluationError(f"{manifest}: invalid slug {slug!r}")
        if slug != child.name:
            raise EvaluationError(f"{manifest}: slug {slug!r} does not match directory {child.name!r}")
        if slug in seen_slugs:
            raise EvaluationError(f"Duplicate evaluation slug {slug!r}")
        seen_slugs.add(slug)

        title = str(data.get("title", "")).strip()
        short_title = str(data.get("short_title") or title).strip()
        version = str(data.get("version", "")).strip()
        date = str(data.get("date", "")).strip()
        summary = str(data.get("summary", "")).strip()
        if not title or not summary:
            raise EvaluationError(f"{manifest}: title and summary are required")
        parse_semver(version)
        if not DATE_RE.fullmatch(date):
            raise EvaluationError(f"{manifest}: invalid date {date!r}; expected YYYY-MM-DD")

        page_md = child / "page.md"
        if not page_md.is_file():
            raise EvaluationError(f"{manifest}: missing {page_md}")

        if type(data.get("zero_shadow")) is not bool:
            raise EvaluationError(f"{manifest}: expected a boolean zero_shadow")
        schema = data.get("schema_files", [])
        if (not isinstance(schema, list) or len(schema) != len(BUNDLE_FILES)
                or not all(isinstance(name, str) for name in schema) or set(schema) != BUNDLE_FILES):
            raise EvaluationError(f"{manifest}: expected the eight standalone evaluation files")
        canary = data.get("canary_guid")
        if not isinstance(canary, str) or not re.fullmatch(
                rf"tbe-eval-{slug}-canary:[0-9a-f]{{8}}(?:-[0-9a-f]{{4}}){{3}}-[0-9a-f]{{12}}", canary):
            raise EvaluationError(f"{manifest}: invalid canary_guid for {slug}")
        raw_versions = data.get("versions")
        if not isinstance(raw_versions, list) or not raw_versions:
            raise EvaluationError(f"{manifest}: versions must be a non-empty list")

        versions: list[EvaluationRelease] = []
        seen_vers: set[str] = set()
        for rv in raw_versions:
            if not isinstance(rv, dict):
                raise EvaluationError(f"{manifest}: each version entry must be a mapping")
            rv_ver = str(rv.get("version", "")).strip()
            rv_date = str(rv.get("date", "")).strip()
            rv_sum = str(rv.get("summary", "")).strip()
            rv_tar = str(rv.get("tarball", "")).strip()
            rv_sha = str(rv.get("sha256", "")).strip()
            parse_semver(rv_ver)
            if rv_ver in seen_vers:
                raise EvaluationError(f"{manifest}: duplicate release version {rv_ver!r}")
            seen_vers.add(rv_ver)
            if not DATE_RE.fullmatch(rv_date):
                raise EvaluationError(f"{manifest}: invalid release date {rv_date!r}")
            if rv_tar != f"releases/tbe-eval-{slug}-v{rv_ver}.tar.gz":
                raise EvaluationError(f"{manifest}: unexpected release tarball {rv_tar!r}")
            tar_path = child / rv_tar
            tar_src: Path | None = tar_path if tar_path.is_file() else None
            if require_tarballs and tar_src is None:
                raise EvaluationError(f"{manifest}: missing release tarball {tar_path}")
            if not SHA256_RE.fullmatch(rv_sha):
                raise EvaluationError(f"{manifest}: invalid sha256 {rv_sha!r}")
            if tar_src is not None:
                actual_sha = sha256_file(tar_src)
                if actual_sha != rv_sha:
                    raise EvaluationError(
                        f"{manifest}: sha256 mismatch for {rv_tar}: expected {rv_sha}, got {actual_sha}"
                    )
            size_bytes = rv.get("size_bytes")
            q_count = rv.get("question_count")
            if type(size_bytes) is not int or size_bytes < 1 or type(q_count) is not int or q_count < 1:
                raise EvaluationError(f"{manifest}: expected positive size_bytes and question_count")
            if tar_src and tar_src.stat().st_size != size_bytes:
                raise EvaluationError(f"{manifest}: size_bytes mismatch for {rv_tar}")
            citation = None
            if tar_src:
                internal, files = read_bundle(tar_src)
                if (internal["question_count"] != q_count
                        or internal.get("zero_shadow") is not data["zero_shadow"]
                        or files["CANARY.txt"] != f"{canary}\n".encode()):
                    raise EvaluationError(f"{manifest}: inconsistent release metadata or canary")
                try:
                    citation = files["CITATION.bib"].decode("utf-8")
                except UnicodeDecodeError as exc:
                    raise EvaluationError(f"{manifest}: invalid citation encoding") from exc
                if not citation.strip():
                    raise EvaluationError(f"{manifest}: missing citation")
            tar_name = Path(rv_tar).name
            stem = tar_name.removesuffix(".tar.gz")
            versions.append(
                EvaluationRelease(
                    version=rv_ver,
                    date=rv_date,
                    summary=rv_sum,
                    tarball=rv_tar,
                    sha256=rv_sha,
                    size_bytes=size_bytes,
                    question_count=q_count,
                    tarball_src=tar_src,
                    tarball_href=f"evaluations/{slug}/{tar_name}",
                    bib_href=f"evaluations/{slug}/{stem}.bib",
                    citation=citation,
                )
            )
        versions.sort(key=lambda r: parse_semver(r.version), reverse=True)
        if versions[0].version != version:
            raise EvaluationError(
                f"{manifest}: top-level version {version!r} must match newest release {versions[0].version!r}"
            )
        datasets.append(
            EvaluationDataset(
                slug=slug,
                title=title,
                short_title=short_title,
                version=version,
                date=date,
                summary=summary,
                zero_shadow=bool(data.get("zero_shadow", False)),
                canary_guid=canary,
                license=str(data.get("license", "CC-BY-4.0 / Apache-2.0")).strip(),
                schema_files=tuple(schema),
                versions=tuple(versions),
                source_dir=child,
                page_md=page_md,
            )
        )
    if require_tarballs:
        listed = {v.tarball_src for ds in datasets for v in ds.versions}
        for path in sorted(evals_dir.glob("*/releases/*.tar.gz")):
            if path not in listed:
                raise EvaluationError(f"{path}: unlisted release archive")
    return datasets


def check_releases_immutable(repo_root: Path, base_ref: str) -> None:
    """Verify that no existing release tarball under ``evaluations/*/releases/`` was modified or deleted."""
    proc = subprocess.run(
        ["git", "diff", "--no-renames", "--name-status", base_ref, "HEAD", "--", "evaluations"],
        cwd=repo_root,
        capture_output=True,
        text=True,
        check=True,
    )
    violations: list[str] = []
    for line in proc.stdout.splitlines():
        parts = line.split("\t")
        if len(parts) < 2:
            continue
        status = parts[0]
        rel_path = parts[1]
        if "/releases/" in rel_path and rel_path.endswith(".tar.gz") and status != "A":
            violations.append(f"{status}\t{rel_path}")
    if violations:
        raise EvaluationError(
            "Immutable evaluation release archive(s) modified or deleted:\n"
            + "\n".join(violations)
        )


def main(argv: list[str] | None = None) -> int:
    import argparse

    ap = argparse.ArgumentParser(description="Validate Topology by Example evaluation datasets.")
    ap.add_argument("--check", action="store_true", help="Validate all dataset.yaml manifests and tarballs.")
    ap.add_argument("--check-releases", action="store_true", help="Enforce immutability of existing release tarballs.")
    ap.add_argument("--base", default="origin/main", help="Base git ref for --check-releases.")
    ap.add_argument("--dir", default="evaluations", help="Evaluations root directory.")
    args = ap.parse_args(argv)
    evals_dir = Path(args.dir)
    if args.check:
        ds = discover_evaluations(evals_dir, require_tarballs=True)
        print(f"evaluations check passed: {len(ds)} dataset(s)")
    if args.check_releases:
        check_releases_immutable(Path.cwd(), args.base)
        print(f"evaluations release immutability check passed against {args.base}")
    if not args.check and not args.check_releases:
        ds = discover_evaluations(evals_dir, require_tarballs=False)
        for d in ds:
            print(f"{d.slug}: v{d.version} ({len(d.versions)} release(s))")
    return 0


if __name__ == "__main__":
    sys.exit(main())
