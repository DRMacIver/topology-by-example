"""The product of two copies of the ordinary theory, coupled by one inclusion.

Keep the query transfers first, including their original names and proof terms.
The extra lists are the mathematical arguments in notes/subspaces. They are
experimental, not additions to the canonical theory.
"""
from __future__ import annotations

from ..pair_coverage import Theory
from ..query_relations import RELATIONAL_TRANSFERS
from . import REL

# These lists supplement the rules compiled by the query engine.
HEREDITARY = """
cardinality-at-most-c cardinality-at-most-2-to-c
cardinality-less-than-2-to-c below-measurable locally-countable locally-finite
partition-topology alexandrov artinian noetherian finitely-many-open-sets
gdelta-space perfectly-normal perfectly-normal-t1 finite-cantor-bendixson-rank
countable-dimensional semimetrizable k1-hausdorff k2-hausdorff
kc-square strongly-kc separable-compression w-space reznichenko well-based
countable-k-network sigma-locally-finite-k-network sigma-locally-finite-network
sigma-locally-finite-base aleph-space aleph-zero-space sigma-space
t-d monotonically-normal developable moore-space embeds-in-w-group
countable-fan-tightness countable-strong-fan-tightness alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4
door hereditarily-connected hereditarily-lindelof hereditarily-paracompact
hereditarily-realcompact hereditarily-collectionwise-normal
regular-hausdorff tychonoff-space completely-normal-hausdorff functionally-hausdorff urysohn
locally-hausdorff kc-space weak-hausdorff unique-sequential-limits
countable-network countable-spread weight-at-most-c
sequentially-discrete countable-sets-closed gdelta-points gdelta-diagonal p-space
zero-dimensional submetrizable ultrametrizable locally-metrizable locally-pseudometrizable
embeddable-in-euclidean-space has-cofinite-topology
""".split()

CLOSED = """
countably-compact limit-point-compact countable-extent hemicompact k-omega-1-space k-omega-3-space
realcompact locally-relatively-compact
normal-hausdorff pseudonormal collectionwise-hausdorff collectionwise-normal
strongly-collectionwise-normal ultraconnected ultranormal
strongly-paracompact ultraparacompact meta-lindelof para-lindelof submetacompact
subparacompact shrinking van-douwen-d-space
menger rothberger omega-lindelof omega-menger omega-rothberger omega-choose-groupable
k-lindelof k-menger k-rothberger markov-menger markov-rothberger 2-markov-menger
strategically-menger strategically-rothberger markov-k-menger markov-k-rothberger
strategically-k-menger strategically-k-rothberger sigma-relatively-compact
k2-space k3-space weakly-infinite-dimensional
""".split()

OPEN = """
locally-path-connected locally-arc-connected locally-contractible locally-simply-connected
locally-euclidean locally-euclidean-half-space locally-n-euclidean locally-n-euclidean-half-space
locally-one-euclidean locally-half-line locally-orderable
baire hyperconnected extremally-disconnected strongly-choquet
semi-hausdorff countable-pi-character countable-pi-weight
c-space b-space
""".split()

LOCALLY_CLOSED = """
compact-open-basis quasi-sober sober
sequential pseudoradial weakly-first-countable symmetrizable
""".split()


def qualifiers(record):
    """Translate true flags only. In old KBs false means *unrequested*."""
    for key, requested in (record.get('embed_quals') or {}).items():
        if not requested:
            continue
        name = key.removeprefix('not_').replace('_', '-')
        if name not in REL:
            raise ValueError(f'Unrecognised embedding qualifier {key!r}')
        yield ('~' if key.startswith('not_') else '') + name


def embeddings(records):
    """Only unconditional embeddings. Never remove an assumption to obtain a rule."""
    for record in records:
        if record['relation'] == 'embeds' and not record.get('axioms'):
            yield record


def applies(rule, args, profiles):
    """Guarded operator embeddings require evidence about the indicated operand."""
    facts = {'nonempty': ('empty-space-property', False), 'compact': ('compact', True),
             'noncompact': ('compact', False)}
    return not rule.get('guards') and all(
        guard in facts and 0 <= index < len(args) and facts[guard] in profiles.get(args[index], ())
        for guard, index in (rule.get('embed_guard') or {}).items())


def _signed(prop, positive):
    return prop if positive else '~' + prop


def embedding_rules(transfers):
    """For embeds(Y,X), the target X supplies the premise and Y gets the conclusion."""
    prefix = {'source': 'Y.', 'target': 'X.'}
    for rule in embeddings(transfers):
        if rule.get('embed_guard'):
            # Operand conditions are meaningful only for a specific constructor.
            continue
        guards = [_signed(prefix[role] + p, b) for role, p, b in rule.get('guards', ())]
        yield (rule['id'], [*qualifiers(rule), *guards, 'X.' + rule['premise_prop']],
               'Y.' + rule['conclusion_prop'])


def doubled(variables, rules, transfers=RELATIONAL_TRANSFERS):
    """Use independent local condition variables even on the smallest projection."""
    n = max(variables.values(), default=0)
    ids = {side + p: i + offset for side, offset in [('X.', 0), ('Y.', n)]
           for p, i in variables.items()}
    ids.update((p, 2*n+i) for i, p in enumerate(REL, 1))
    clauses = []
    for label, clause in rules:
        clauses.append(('X.' + label, clause))
        clauses.append(('Y.' + label, [i+n if i > 0 else i-n for i in clause]))

    def lit(s):
        return -ids[s[1:]] if s.startswith('~') else ids[s]

    def implies(premises, conclusions, source='inclusion'):
        for conclusion in conclusions.split():
            clauses.append((f'{source}: {premises} => {conclusion}',
                            [-lit(p) for p in premises.split()] + [lit(conclusion)]))

    for name, premises, conclusion in embedding_rules(transfers):
        implies(' '.join(premises), conclusion, 'query/' + name)

    for p in variables:
        if not p.startswith('?'):
            implies(f'~proper X.{p}', f'Y.{p}', 'identity')
            implies(f'~proper Y.{p}', f'X.{p}', 'identity')
    for guard, props in [('', HEREDITARY), ('closed ', CLOSED), ('open ', OPEN),
                         ('locally-closed ', LOCALLY_CLOSED),
                         ('dense ', 'semi-hausdorff semiregular countable-pi-weight '
                                    'countable-chain-condition'.split()),
                         ('open closed ', 'weakly-lindelof pseudocompact cozero-complemented '
                                          'connected-quasicomponents strongly-zero-dimensional'.split())]:
        for p in props:
            implies(f'{guard}X.{p}', f'Y.{p}', 'restriction')

    for p in ('nondegenerate at-least-three-points at-least-four-points '
              'has-nontrivial-convergent-sequence contains-beta-nat').split():
        implies('Y.' + p, 'X.' + p)

    # Equality, empty images and the topology of the range.
    implies('~proper', 'open closed dense')
    implies('closed dense', '~proper')
    implies('X.empty-space-property', '~proper')
    implies('Y.empty-space-property', 'open closed nowhere-dense')
    implies('X.subsingleton proper', 'Y.empty-space-property')
    implies('open', 'locally-closed')
    implies('closed', 'locally-closed')
    implies('dense locally-closed', 'open')
    implies('open nowhere-dense', 'Y.empty-space-property')
    implies('dense nowhere-dense', 'X.empty-space-property')
    implies('locally-closed ~nowhere-dense Y.subsingleton', 'open')
    implies('locally-closed ~nowhere-dense Y.discrete', 'X.has-isolated-point')
    implies('closed X.connected proper Y.discrete', 'nowhere-dense')
    implies('X.t1 X.connected proper Y.discrete', 'nowhere-dense')

    # The closure is taken in X, even when the topology is not Hausdorff.
    implies('X.compact', 'compact-closure')
    implies('dense compact-closure', 'X.compact')
    implies('closed Y.compact', 'compact-closure')
    implies('closed compact-closure', 'Y.compact')
    implies('X.kc-space Y.compact', 'closed')
    implies('X.strongly-kc Y.countably-compact', 'closed')
    implies('X.weak-hausdorff Y.t2 Y.compact', 'closed')
    implies('X.r1 Y.compact', 'compact-closure')
    implies('X.kc-space Y.weakly-locally-compact', 'locally-closed')
    implies('X.t2 compact-closure locally-closed', 'Y.locally-compact')
    implies('X.anticompact compact-closure', 'Y.finite')
    implies('X.p-space X.t1 Y.countable', 'closed Y.discrete')
    implies('X.countable-sets-closed Y.countable', 'closed Y.discrete')
    implies('X.t-d Y.subsingleton ~open', 'nowhere-dense')
    implies('X.t-d Y.discrete', 'locally-closed')
    implies('X.t1 Y.finite', 'closed')
    implies('X.linearly-orderable', 'Y.go-space')
    implies('dense X.semiregular Y.countable-pi-weight', 'X.countable-pi-weight')

    # Spaces where few different placements are possible.
    implies('X.discrete', 'open closed')
    implies('X.indiscrete ~Y.empty-space-property', 'dense')
    implies('X.partition-topology open', 'closed')
    implies('X.partition-topology closed', 'open')
    implies('X.door ~open', 'closed')
    implies('X.almost-discrete ~Y.discrete', 'Y.almost-discrete')
    implies('X.connected open closed proper', 'Y.empty-space-property')
    implies('X.hyperconnected ~nowhere-dense', 'dense')
    implies('X.has-generic-point open ~Y.empty-space-property', 'Y.has-generic-point')
    implies('X.has-focal-point closed ~Y.empty-space-property', 'Y.has-focal-point')

    # Upward transfers, and the effect of density on isolated points.
    implies('open Y.has-isolated-point', 'X.has-isolated-point')
    implies('closed Y.has-closed-point', 'X.has-closed-point')
    implies('closed Y.closed-discrete-continuum', 'X.closed-discrete-continuum')
    implies('dense X.has-isolated-point', 'Y.has-isolated-point')
    implies('dense X.t1 Y.has-isolated-point', 'X.has-isolated-point')
    implies('~nowhere-dense X.scattered', 'Y.has-isolated-point')
    for p in ('separable connected hyperconnected countable-chain-condition density-at-most-c '
              'has-generic-point strongly-connected pseudocompact weakly-lindelof '
              'baire second-category').split():
        implies('dense Y.' + p, 'X.' + p)
    return Theory(ids, clauses)
