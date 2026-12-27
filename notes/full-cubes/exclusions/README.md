# Sign patterns that ZFC cannot supply

A full cube needs a space in ZFC for every sign pattern on its properties.
So one model of ZFC without an example of a pattern rules out every full
cube containing the properties in it. The patterns below are ruled out this
way. Each negative statement assumes that the theory named is consistent.

| In a model of | These properties | Imply | Status |
|---|---|---|---|
| ZFC with a singular continuum and suitable powers | $T_0$, semiregular, radial, density at most $\mathfrak c$ | cardinality at most $2^{\mathfrak c}$ | bound in Lean, consistency on paper |
| [PFA](pfa-pseudoradial.md) | $k_2$, countably tight, countable-dimensional | pseudoradial | [in Lean](../../../content/theorems/pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md) |
| [V = L](meta-lindelof-pi-character.md) | countably paracompact, submetacompact, density at most $\mathfrak c$, countable π-character | meta-Lindelöf | [in Lean](../../../content/theorems/gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md) |
| [V = L](meta-lindelof-tightness.md) | the same with countable tightness for countable π-character | meta-Lindelöf | paper |
| [V = L](lindelof.md) | countably paracompact, meta-Lindelöf, weakly locally compact, density at most $\mathfrak c$, and finitely generated homology or pseudocompactness | Lindelöf | paper |

Every paper proof was rederived by a separate checker, who found no
remaining gap. Two of the implications are also proved
in Lean. The first assumes PFA and $\mathfrak c=\aleph_2$, which PFA implies. The
second assumes GCH and diamond for stationary systems, which hold under V = L.
The two implications marked paper have no Lean proof. That a model
of each theory lacks the pattern is argued on paper in every case.

## Two sets of 35 that fail

Both of these looked like the shortest way from 34 to 35.

* Replace *radial* by *pseudoradial* in a 34-cube and add countable
  tightness. This needs a $k_2$, countably tight, countable-dimensional
  space that is not pseudoradial. PFA excludes it.
* In one of the [six 34-cubes with countable
  tightness and a density coordinate](../maximality.md#twelve-cubes-with-countable-tightness), replace
  countable metacompactness by countable
  paracompactness and submetacompactness. This needs a space failing only
  meta-Lindelöfness, and others failing only Lindelöf-type properties.
  V = L excludes them.

The [frontier note](../frontier.md#sets-of-35-one-swap-away) lists the sets one swap away from the six
cubes with countable tightness and a density coordinate that pass the known tests. The closest lacks two spaces. Test the missing patterns of
a new candidate against PFA and V = L before looking for examples.

## Effect on the bound

**These implications leave the upper bound at 42.** With the theorems recorded
when they were tested, before [two later arguments](../lowering-the-bound.md) excluded twelve of
them, all thirteen 42-sets saved in
[projection42.json](../bounds/projection42.json) allowed every sign pattern
in every recorded context, and also in the two further models of PFA and
of V = L with the implications above added. The sets all contain the same 21
properties. By the [common cube construction](../core-cube.md) those 21 form a full
cube in ZFC. So an exclusion that lowers the bound must use other
properties.

## The row with a singular continuum

The first choice had radiality, $T_0$, semiregularity, density at most
$\mathfrak c$ and cardinality at most $2^{\mathfrak c}$ among its properties.
A full cube on it needs this row:

> $T_0$, semiregular, radial, density at most $\mathfrak c$,
> cardinality greater than $2^{\mathfrak c}$.

*Proof, in Lean.* If $\mathfrak c$ is singular, a space with the first four
properties has
[at most $2^{2^{<\mathfrak c}}$ points](../../../content/theorems/radial-semiregular-singular-continuum-cardinality.md).

*Proof, informal.* It is consistent that $\mathfrak c$ is singular and
$2^{2^{<\mathfrak c}}=2^{\mathfrak c}$. Start with GCH and use Easton forcing
to get $2^{\aleph_0}=\aleph_{\omega_1}$,
$2^{\aleph_\alpha}=\aleph_{\omega_1+\alpha}$ for successor $\alpha<\omega_1$,
and $2^{\aleph_\beta}=\aleph_{\omega_1\cdot2+1}$ for successor $\beta$ with
$\omega_1<\beta<\omega_1\cdot2$. Then
$2^{<\mathfrak c}=\aleph_{\omega_1\cdot2}$. By König's theorem and
monotonicity $2^{\mathfrak c}=\aleph_{\omega_1\cdot2+1}$. The continuum
function is constant on the successor cardinals between $\mathfrak c$ and
$\lambda=\aleph_{\omega_1\cdot2}$, so
$2^\lambda=(2^{\aleph_{\omega_1+1}})^{\omega_1}=\aleph_{\omega_1\cdot2+1}$.
In this model the row has no example, so ZFC does not prove that one exists.
The forcing step is not formalised.

An independent pass checked both arguments. The result does not say that
the row is impossible in every model.

The same row with *pseudoradial* in place of *radial* has
[an example in ZFC](../../../content/spaces/independent-powerset/index.md),
with a Lean proof.

The result does not lower the upper bound of 42: the thirteen 42-sets saved
in [projection42.json](../bounds/projection42.json) also allow every sign
pattern in a model that omits the row. The option `--deny` of
`tools/cube_bound.py` adds such a model to a search.

This note was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
