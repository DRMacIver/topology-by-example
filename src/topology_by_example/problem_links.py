"""Signed transfer of catalogue answers, with shortest proof paths."""
from __future__ import annotations

from collections import defaultdict, deque
import re

MODULE = 'TopologyByExample.OpenProblems.Links'
LINK = re.compile(r'(implies|incompatible|exhaustive)([0-9]+)_([0-9]+)')


def statement(names, key):
    a, b, kind = key
    x, y = names[a], names[b]
    return {'implies': f'{x} → {y}', 'incompatible': f'¬ ({x} ∧ {y})',
            'exhaustive': f'{x} ∨ {y}'}[kind]


def read_links(names, declarations):
    """Require agreement with the actual Lean statement, including its direction."""
    report = dict(checked=True, edges=[], dual_relations=[])
    for decl in declarations:
        if not decl.name or not decl.name.startswith(MODULE + '.'):
            continue
        tag = decl.name.removeprefix(MODULE + '.')
        match = LINK.fullmatch(tag)
        if not match:
            continue
        kind, left, right = match.groups()
        a, b = 'TBE-OP-' + left, 'TBE-OP-' + right
        expected = f'public theorem {tag} : ' + statement(names, (a, b, kind))
        if ' '.join(decl.statement.split()) != expected:
            raise ValueError(f'Invalid problem link {tag}')
        if kind == 'implies':
            report['edges'].append({'from': a, 'to': b, 'proof': decl.name})
        else:
            report['dual_relations'].append(dict(universal=a, existential=b, relation=kind, proof=decl.name))
    return report


def library_links(names, path):
    from .site.lean_pages import parse_module

    module = parse_module(path.read_text(), MODULE, str(path))
    return read_links(names, (item.decl for item in module.items if item.decl))


def link_proofs(report):
    proofs = {}
    for e in report['edges']:
        proofs[e['from'], e['to']] = e['proof']
    for e in report['dual_relations']:
        a, b = e['universal'], e['existential']
        edge = (negate(a), b) if e['relation'] == 'exhaustive' else (a, negate(b))
        proofs[edge] = e['proof']
    for (a, b), proof in list(proofs.items()):
        proofs[negate(b), negate(a)] = proof
    return proofs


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
