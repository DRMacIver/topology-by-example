"""The cone apex supplies nonemptiness even without a nonempty base."""

from test_frontier import NONEMPTY, two_property_content, write
from topology_by_example import frontier as F
from topology_by_example.conditional_lean import ConditionalProof
from topology_by_example.content import established_conditions, evaluate, load_content
from topology_by_example.sparse_studies import register_recipe


def test_cone_condition_agrees_in_search_evaluation_and_proof_export(tmp_path):
    two_property_content(tmp_path)
    write(tmp_path / 'conditions.yaml', NONEMPTY)
    write(tmp_path / 'operators/uniform-cone.md',
          '---\nname: Cone\narity: 1\nlean: TopologyByExample.UniformCone {arg1}\n---\nCone.\n')
    write(tmp_path / 'operators/product.md',
          '---\nname: Product\narity: 2\nlean: "{arg1} × {arg2}"\n---\nProduct.\n')
    c = load_content(tmp_path)
    c.spaces['x'].lean = {'type': 'Empty'}
    assert established_conditions(c, 'x') == {}
    expr = ('uniform-cone', ('x',))
    row = evaluate(c, expr)
    assert established_conditions(c, row.subject) == {'nonempty': 'lean'}
    bits = F._Bits(c)
    search = F._CandidateEvaluator(c, (), 'proved', bits)
    base = F.Node('x', evaluate(c, 'x'), 0, 1, 0)
    assert search.apply('uniform-cone', [base]) == bits.of(c, row.subject, row, 'proved')
    assert search.apply('uniform-cone', [base]) & (1 << bits.cond['nonempty'])

    # A downstream binary construction must receive the cone's instance, with
    # no attempted proof of the false proposition Nonempty Empty.
    sid = register_recipe(c, ('product', (expr, expr)))
    assert established_conditions(c, sid) == {'nonempty': 'lean'}
    proof = ConditionalProof(c, ())
    _, statement = proof.condition(sid, 'nonempty')
    assert 'UniformCone' in statement and '×' in statement
    assert all(': Nonempty Empty :=' not in line for line in proof.lines)
    assert any('inferInstance' in line for line in proof.lines)
