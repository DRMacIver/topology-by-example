"""Loader, validator, and release-immutability checks for Topology by Example evaluations."""
from __future__ import annotations

import hashlib
import re
import subprocess
import sys
from dataclasses import dataclass
from pathlib import Path

from .yaml_load import safe_load_yaml

EVAL_SLUG_RE = re.compile(r"^[a-z0-9][a-z0-9-]*$")
SEMVER_RE = re.compile(r"^(\d+)\.(\d+)\.(\d+)$")
DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")


class EvaluationError(Exception):
    """Invalid evaluation metadata, missing/corrupt release tarball, or broken immutability."""


@dataclass(frozen=True)
class EvaluationRelease:
    version: str
    date: str
    summary: str
    tarball: str  # relative to dataset directory, e.g. releases/tbe-eval-frontier-triples-v1.0.0.tar.gz
    sha256: str
    size_bytes: int | None
    question_count: int | None
    tarball_src: Path | None
    tarball_href: str  # site-relative href, e.g. evaluations/frontier-triples/tbe-eval-frontier-triples-v1.0.0.tar.gz
    bib_href: str


@dataclass(frozen=True)
class EvaluationDataset:
    slug: str
    title: str
    short_title: str
    version: str
    date: str
    summary: str
    zero_shadow: bool
    canary_guid: str | None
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
            if not rv_tar.startswith("releases/") or not rv_tar.endswith(".tar.gz"):
                raise EvaluationError(f"{manifest}: tarball must be releases/*.tar.gz, got {rv_tar!r}")
            tar_path = child / rv_tar
            tar_src: Path | None = tar_path if tar_path.is_file() else None
            if require_tarballs and tar_src is None:
                raise EvaluationError(f"{manifest}: missing release tarball {tar_path}")
            if rv_sha and not SHA256_RE.fullmatch(rv_sha):
                raise EvaluationError(f"{manifest}: invalid sha256 {rv_sha!r}")
            if tar_src is not None and rv_sha:
                actual_sha = sha256_file(tar_src)
                if actual_sha != rv_sha:
                    raise EvaluationError(
                        f"{manifest}: sha256 mismatch for {rv_tar}: expected {rv_sha}, got {actual_sha}"
                    )
            size_bytes = int(rv["size_bytes"]) if rv.get("size_bytes") is not None else (
                tar_src.stat().st_size if tar_src is not None else None
            )
            q_count = int(rv["question_count"]) if rv.get("question_count") is not None else None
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
                canary_guid=(str(data["canary_guid"]).strip() if data.get("canary_guid") else None),
                license=str(data.get("license", "CC-BY-4.0 / Apache-2.0")).strip(),
                schema_files=tuple(str(x) for x in (data.get("schema_files") or ())),
                versions=tuple(versions),
                source_dir=child,
                page_md=page_md,
            )
        )
    return datasets


def check_releases_immutable(repo_root: Path, base_ref: str) -> None:
    """Verify that no existing release tarball under ``evaluations/*/releases/`` was modified or deleted."""
    proc = subprocess.run(
        ["git", "diff", "--name-status", f"{base_ref}...HEAD", "--", "evaluations"],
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
