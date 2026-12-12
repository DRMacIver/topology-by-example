"""Preserve quantified antecedents while projecting and comparing questions."""
from __future__ import annotations

from contextlib import closing

from .discovery import IncrementalSAT
from .problem_terms import head, space_body

CH = '(Cardinal.continuum : Cardinal.{0}) = Cardinal.aleph 1'
ASSUMPTIONS = {
    'ch': CH,
    '~ch': '¬ (' + CH + ')',
    'ma-not-ch': 'TopologyByExample.SetTheory.MartinsAxiom ∧ ¬ (' + CH + ')',
    'bounding-equals-dominating': ('TopologyByExample.CardinalCharacteristics.boundingNumber = '
                                   'TopologyByExample.CardinalCharacteristics.dominatingNumber'),
}


def split_prefix(term):
    domains = []
    while head(term) == 'all' and term[1] != 'Type' and len(domains) < 4:
        domains.append(term[1])
        term = term[2]
        if space_body(term) is not None:
            return domains, term
    return (), None


def hypothesis(domain):
    """Propose a guard spelling. The proof must apply the exact hypothesis."""
    if head(domain) in ('Eq', 'Ne') and domain[1:3] == ['Cardinal', 'Cardinal.continuum']:
        rhs = domain[3]
        if (head(rhs) == 'DFunLike.coe' and rhs[-2] == 'Cardinal.aleph'
                and head(rhs[-1]) == 'OfNat.ofNat' and rhs[-1][2] == '1'):
            return 'ch' if head(domain) == 'Eq' else '~ch'
    if (head(domain) == 'And' and domain[1] == 'TopologyByExample.SetTheory.MartinsAxiom'
            and hypothesis(domain[2]) == '~ch'):
        return 'ma-not-ch'
    if domain == ['Eq', 'Cardinal', 'TopologyByExample.CardinalCharacteristics.boundingNumber',
                  'TopologyByExample.CardinalCharacteristics.dominatingNumber']:
        return 'bounding-equals-dominating'
    return None


def specialise(domains):
    """One admissible instance suffices for a necessary existence condition.

    Numerical choices are discarded after instantiation. No dependent
    hypothesis is treated as a free fact about all parameter values.
    """
    if len(domains) == 1 and (guard := hypothesis(domains[0])):
        return ['guard'], guard
    args = []
    for domain in domains:
        if domain == 'Nat':
            args.append('5')
        elif domain == 'Cardinal':
            args.append('(ℵ₀ : Cardinal.{0})')
        elif head(domain) in ('LE.le', 'LT.lt') and domain[1] == 'Nat':
            args.append('(by decide)')
        elif head(domain) == 'LE.le' and domain[1] == 'Cardinal' and domain[-2:] == ['Cardinal.aleph0', 0]:
            args.append('le_rfl')
        else:
            return None
    return args, None


def in_model(data, assumption=None):
    """Make a local copy with a single explicit context, never modify the scan."""
    if assumption is not None and assumption not in ASSUMPTIONS:
        raise ValueError(f'Unknown context: {assumption}')
    questions = dict(data['model_questions'])
    profiles = dict(data['profiles'])
    # The axioms used for recipes and the catalogue have different vocabularies.
    # Admit only exact matches, never arbitrary combinations of model witnesses.
    if assumption:
        questions.update(data['conditional_questions'].get(assumption, {}))
        if assumption in ('ch', '~ch'):
            with closing(IncrementalSAT(data['variables'], data['clauses'])) as sat:
                for label, facts in data['guarded'].items():
                    key, _, requirement = label.partition(' assuming ')
                    if requirement == assumption:
                        seed = set(map(tuple, profiles.get(key, ()))) | set(map(tuple, facts))
                        properties = [p for p in data['variables'] if not p.startswith('?')]
                        profiles[key] = sorted(sat.closure(seed, properties))
    return dict(data, questions=questions, profiles=profiles, links=data['model_links'],
                guarded={}, model_context=assumption or 'single model')
