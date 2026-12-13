"""Inspect a completed theory scan or simulate one additional hypothesis."""
from __future__ import annotations

import argparse
import gzip
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'src'))

from topology_by_example.discovery import signed
from topology_by_example.portfolios import attach_evidence, portfolio
from topology_by_example.problem_links import link_proofs, negate
from topology_by_example.theory_engine import Engine, guidance, untag
from topology_by_example.problem_parameters import ASSUMPTIONS, in_model


def literals(engine, text):
    facts = []
    for item in text.split(','):
        lit = (untag(item.strip()), not item.strip().startswith('~'))
        if lit[0] not in engine.properties:
            raise ValueError(f'Unknown property: {item}')
        facts.append(lit)
    return facts


def evidence(directory, *, key=None, source=None, lit=None):
    """Locate existing replay certificates without running or trusting a new proof search."""
    results = json.loads((directory / 'report.json').read_text())
    rules = json.loads((directory / 'rules.json').read_text())
    if key is not None and key in rules['answers']:
        yield rules['answers'][key]
    for pid, entry in rules['cells']['facts'].items():
        if key == pid or (entry['space'] == source and lit == (entry['property'], entry['sign'])):
            yield entry
    for item in results['proofs'] + results['named_proofs']:
        if key is not None and (key == item.get('goal') or (
                item.get('kind') == 'exclusion' and key in item['goals'])):
            yield {k: v for k, v in item.items() if k != 'goals'}
        elif (source and source == item.get('recipe', item.get('source'))
              and list(lit) in item.get('assignment', item.get('conclusions', []))):
            yield item


def query(data, report, args):
    assumption = getattr(args, 'assuming', None)
    model = getattr(args, 'model', False) or bool(assumption)
    if args.answer and untag(args.answer) in data.get('consistency', []):
        model = True
    if model:
        if 'model_links' not in data:
            raise ValueError('Run a new scan to enable model-level queries')
        data = in_model(data, assumption)
        if args.problem or args.rank:
            report = guidance(data, limit=args.limit if args.rank == 'conjectures' else 0,
                              gaps=None if args.rank == 'obligations' else ())
        return dict(context=data['model_context'], assumption=ASSUMPTIONS.get(assumption),
                    interpretation='Truth of propositions in this model only',
                    result=_query(data, report, args))
    return _query(data, report, args)


def _query(data, report, args):
    if args.want and not args.space:
        raise ValueError('--want requires --space')
    if args.rank == 'portfolio':
        cached = report.get('portfolio')
        if (cached and args.limit == cached['budget'] and args.pool_limit is None
                and not args.screen and not args.restrict):
            result = cached
        else:
            engine = Engine.load(data)
            result = portfolio(engine, report, args.limit, pool_limit=args.pool_limit,
                               screens=[literals(engine, s) for s in args.screen or ()],
                               restrict=literals(engine, args.restrict) if args.restrict else ())
            attach_evidence(result, report, data['links'])
        if args.details:
            return result
        counts = ('goals', 'marginal', 'unique', 'shared_with_earlier', 'alternatives')
        return dict(hypothetical=True, budget=result['budget'], search=result['search'],
                    eligible=result['eligible'], pool_groups=result['pool_groups'],
                    restrictions=result['restrictions'], rejected=len(result['rejected']),
                    screening=[dict(profile=s['profile'], refuted=len(s['refuted']),
                                    undecided=s['undecided']) for s in result['screening']],
                    applications_checked=result['applications_checked'],
                    selected=[dict(rank=c['rank'], forbid=c['forbid'],
                                   **{k: len(c[k]) for k in counts}) for c in result['selected']])
    if args.rank:
        if getattr(args, 'restrict', None) or getattr(args, 'screen', None):
            engine = Engine.load(data)
            return engine.compare_conjectures(
                report, limit=args.limit,
                restrict=literals(engine, args.restrict) if args.restrict else (),
                screen=literals(engine, args.screen) if args.screen else ())
        return report[args.rank][:args.limit]
    engine = Engine.load(data)
    base = engine.close(preclosed=True)
    if args.space:
        if args.space not in base.profiles:
            raise ValueError(f'Unknown or conditional source: {args.space}')
        if args.want:
            wanted, = literals(engine, args.want)
            facts = base.profiles[args.space]
            opposite = (wanted[0], not wanted[1])
            answer = wanted if wanted in facts else opposite if opposite in facts else None
            return dict(source=args.space, requested=signed(wanted), result=signed(answer) if answer else None,
                        evidence=list(evidence(args.output, source=args.space, lit=answer)) if answer else [])
        return dict(source=args.space, facts=sorted(map(signed, base.profiles[args.space])))
    if args.problem:
        key = args.problem
        if (key not in data.get('logical_types', {}) and key not in engine.questions
                and not any(a in base.answers for a in (key, negate(key)))):
            raise ValueError(f'Unknown problem or no unconditional direction: {key}')
        info = next((h for h in report['hubs'] if h['id'] == key), {})
        proofs = link_proofs(data['links'])
        routes = {target: [proofs[edge] for edge in zip(path, path[1:])]
                  for direction in ('if_proved', 'if_disproved')
                  for target, path in info.get(direction, {}).items()}
        # Keep direct checked relations to settled questions visible even
        # when the impact report has nothing left to resolve.
        historical = [dict(source=a, target=b, proof=proof,
                           model_only=(a, b) not in proofs)
                      for (a, b), proof in sorted(link_proofs(data.get('model_links', data['links'])).items())
                      if untag(a) == key]
        return dict(question=key, logical_type=data.get('logical_types', {}).get(key),
                    direct_links=historical, evidence=list(evidence(args.output, key=key)), routes=routes,
                    consistency_question=key in engine.consistency, model=data['questions'].get(key),
                    answers={a: base.answers[a] for a in (key, negate(key)) if a in base.answers},
                    reductions=[{k: v for k, v in item.items() if k != 'lemma'}
                                for item in data.get('reductions', {}).get(key, [])],
                    transfers=info)
    trial = engine.close(assume=[args.answer] if args.answer else (),
                         forbidden=literals(engine, args.forbid) if args.forbid else (),
                         witness=literals(engine, args.witness) if args.witness else (), preclosed=True)
    gains = trial.delta(base)
    gains.pop(args.answer, None)
    changes = {k: sorted(map(signed, facts - base.profiles[k])) for k, facts in trial.profiles.items()
               if k in base.profiles and facts - base.profiles[k]}
    caution = None
    if args.answer:
        key = untag(args.answer)
        if args.answer.startswith('~') != engine.questions[key].counterexample:
            caution = engine.conditional_witnesses.get(key)
    return dict(hypothetical=True, conditional_counterexample=caution, assumption=args.answer or args.forbid or args.witness,
                mode='answer' if args.answer else 'forbid' if args.forbid else 'witness',
                additional_catalogue_answers=sum('/' not in k for k in gains),
                additional_study_answers=sum('/' in k for k in gains), answers=gains,
                profile_gains=changes, rounds=trial.rounds)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / 'work/theory', help='scan directory')
    parser.add_argument('--limit', type=int, default=5)
    parser.add_argument('--restrict', help='compare conjecture coverage with extra signed hypotheses')
    parser.add_argument('--pool-limit', type=int, help='consider only the first N groups including alternatives')
    parser.add_argument('--details', action='store_true', help='show portfolio routes and certificates')
    parser.add_argument('--screen', action='append', help='test a hypothetical example and suggest restrictions excluding it')
    parser.add_argument('--want', help='look up one property on --space including available proofs')
    parser.add_argument('--model', action='store_true', help='reason inside one model, including Type C formulas')
    parser.add_argument('--assuming', choices=sorted(ASSUMPTIONS), help='model satisfying this extra hypothesis')
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--rank', choices=['portfolio', 'hubs', 'conjectures', 'obligations'])
    group.add_argument('--problem', help='inspect a catalogue ID or study/pattern')
    group.add_argument('--space', help='inspect a named, constructed or existential source')
    group.add_argument('--answer', help='assume an answer, e.g. ~TBE-OP-5003')
    group.add_argument('--forbid', help='assume no space has these signed properties')
    group.add_argument('--witness', help='assume one space has these signed properties')
    args = parser.parse_args()
    if (args.restrict or args.screen) and args.rank not in ('portfolio', 'conjectures'):
        parser.error('--restrict and --screen require --rank conjectures or portfolio')
    if args.rank != 'portfolio':
        if args.pool_limit is not None or args.details or len(args.screen or ()) > 1:
            parser.error('--pool-limit, --details and multiple examples require --rank portfolio')
        if args.screen:
            args.screen, = args.screen
    try:
        with gzip.open(args.output / 'engine.json.gz', 'rt') as f:
            data = json.load(f)
        guide = json.loads((args.output / 'guidance.json').read_text())
        print(json.dumps(query(data, guide, args), indent=2, ensure_ascii=False))
    except (ValueError, FileNotFoundError) as exc:
        parser.error(str(exc))


if __name__ == '__main__':
    main()
