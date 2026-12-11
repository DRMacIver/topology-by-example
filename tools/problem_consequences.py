"""Find the consequences of either answer to a catalogue problem along checked relationships.

    uv run tools/problem_consequences.py work/relations.json

Implications, incompatibilities and exhaustive alternatives are binary clauses. The two
directions of each clause act on signed answers. Paths in the resulting graph explain every
reported consequence, including consequences reached by contraposition.
"""
from __future__ import annotations

import argparse
from collections import defaultdict, deque
import json
from pathlib import Path

from topology_by_example.yaml_load import safe_load_yaml

ROOT = Path(__file__).resolve().parents[1]


def negate(answer):
    return answer[1:] if answer.startswith("~") else "~" + answer


def graph_from_checked(report):
    if report.get("checked") is not True:
        raise ValueError("Use the output of problem_implications.py --verify")
    graph = defaultdict(set)
    def implication(a, b):
        graph[a].add(b)
        graph[negate(b)].add(negate(a))

    for edge in report["edges"]:
        implication(edge["from"], edge["to"])
    for e in report["dual_relations"]:
        a, b = e["universal"], e["existential"]
        if e["relation"] == "exhaustive":
            implication(negate(a), b)
        elif e["relation"] == "incompatible":
            implication(a, negate(b))
        else:
            raise ValueError(f"Unknown relationship: {e['relation']}")
    return graph


def paths(graph, seed):
    parents = {seed: None}
    todo = deque([seed])
    while todo:
        node = todo.popleft()
        for nxt in sorted(graph.get(node, ())):
            if nxt not in parents:
                parents[nxt] = node
                todo.append(nxt)
    return parents


def path_to(parents, node):
    path = [node]
    while (node := parents[node]) is not None:
        path.append(node)
    return path[::-1]


def consequences(report, records):
    graph = graph_from_checked(report)
    ids = {pid.lstrip("~") for s, ends in graph.items() for pid in (s, *ends)}
    reached = {seed: paths(graph, seed) for pid in sorted(ids) for seed in (pid, negate(pid))}
    known = set()
    for pid in ids & records.keys():
        if records[pid] in ("proved", "disproved"):
            known.add(pid if records[pid] == "proved" else negate(pid))
    forced = {}
    for pid in sorted(ids):
        for seed in (pid, negate(pid)):
            contrary = negate(seed)
            if contrary in reached[seed]:
                forced[contrary] = {"by_contradiction": path_to(reached[seed], contrary)}
    for seed in sorted(known):
        for node in reached[seed]:
            forced.setdefault(node, {"from_record": path_to(reached[seed], node)})
    if any(negate(s) in forced for s in forced):
        raise ValueError("Inconsistent signed conclusions from checked relationships and records")
    unresolved = ids - records.keys() - {s.lstrip("~") for s in forced}
    hubs = []
    for pid in sorted(unresolved):
        answers = []
        for seed in (pid, negate(pid)):
            parents = reached[seed]
            answers.append({s: path_to(parents, s) for s in sorted(parents) if s != seed
                            and s.lstrip("~") in unresolved})
        hubs.append({"id": pid, "if_proved": answers[0], "if_disproved": answers[1]})
    hubs.sort(key=lambda r: (-max(len(r["if_proved"]), len(r["if_disproved"])),
                             -min(len(r["if_proved"]), len(r["if_disproved"])), r["id"]))
    return {"questions_in_graph": len(ids), "signed_edges": sum(map(len, graph.values())),
            "new_consequences": {s: v for s, v in forced.items() if s.lstrip("~") not in records},
            "hubs": hubs}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("--records", type=Path, default=ROOT / "data/open-problems/solutions")
    args = parser.parse_args()
    records = {p.stem: safe_load_yaml(p.read_text())["resolution"] for p in args.records.glob("*.yaml")}
    print(json.dumps(consequences(json.loads(args.report.read_text()), records), indent=2))


if __name__ == "__main__":
    main()
