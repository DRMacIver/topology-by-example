"""Audit the pinned π-Base claims against canonical Lean-backed derivations.

Run with python -m topology_by_example.pibase_coverage [--deduced] [--json].
A match measures coverage via the recorded cross-ids. It does not certify the
cross-id itself, or discharge a construction's set-theoretic assumptions.
"""

from __future__ import annotations

import argparse
from collections import Counter
import json

from . import SOURCES_DIR
from .content import Content, load_content, space_requirements, space_row, witness_only
from .pibase import PiBase, load_pibase


def coverage(c: Content, pb: PiBase, *, deduced: bool = False) -> dict:
    """Account for every assertion, including those outside the main grid."""
    spaces = {uid: s for s in c.spaces.values() for uid in s.pibase_ids}
    props = {}
    for p in c.properties.values():
        if p.pibase_literal:
            uid, positive = p.pibase_literal
            props[uid] = (p.id, positive)
    claims = []
    for sid in sorted(pb.spaces):
        sp = spaces.get(sid)
        row = space_row(c, sp.id) if sp else None
        only = witness_only(c, sp.id) if sp and len(sp.pibase_ids) > 1 else set()
        requires = space_requirements(c, sp.id) if sp else ()
        asserted = pb.asserted(sid)
        values = asserted
        if deduced:
            result = pb.deduce(sid)
            if not result.ok:
                raise ValueError(f"contradictory π-Base deductions for {sid}")
            values = result.values
        for pid, value in sorted(values.items()):
            prop, positive = props.get(pid, (None, True))
            proof = row.derivations.get(prop) if row and prop else None
            if sp is None:
                status = "missing-space"
            elif prop is None:
                status = "missing-property"
            elif row.contradictions:
                raise ValueError(f"contradictory canonical row for {sp.id}")
            elif proof is None or proof.status != "lean":
                status = "unproved"
            elif prop in only:
                # A single witness cannot establish a result for all the
                # distinct examples represented by this family member.
                status = "check-witness"
            elif proof.value != (value == positive):
                status = "disagrees"
            else:
                status = "conditional" if requires else "matches"
            claims.append(dict(space=sid, property=pid, value=value, asserted=pid in asserted,
                               canonical_space=sp.id if sp else None, canonical_property=prop,
                               positive=positive if prop else None, requires=requires, status=status))
    return dict(missing_spaces=sorted(pb.spaces.keys() - spaces.keys()),
                missing_properties=sorted(pb.properties.keys() - props.keys()),
                totals=dict(Counter(x["status"] for x in claims)), claims=claims)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--deduced", action="store_true", help="also include source deductions")
    parser.add_argument("--json", action="store_true", help="include the individual claims")
    args = parser.parse_args()
    pb = load_pibase(SOURCES_DIR / "pi-base")
    report = coverage(load_content(), pb, deduced=args.deduced)
    if not args.json:
        del report["claims"]
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
