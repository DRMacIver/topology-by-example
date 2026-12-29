# Implications under additional hypotheses

There are genuine strengthenings. For example, assume $\mathfrak b=\aleph_1$.
If every compact Hausdorff space of size at most $\mathfrak c$ is
sequentially compact, then every separable completely normal compact
Hausdorff space is countably tight. This is $T ⇒ J$. It has a
[countermodel without the extra hypothesis](pairs.md#the-implication-table).

With **GCH** the situation looks different. Nine properties have fixed
values. Of the five that remain, $A ⇒ B$ is the only implication we can
deduce beyond the unconditional table. Whether it needs any additional
hypothesis is unresolved here.

## GCH and CH

CH alone gives $T,J,I$ and rules out $L,K,V,Mp,Al,Tr$. For instance
$2^{\aleph_1}>\mathfrak c$ precludes uncountable $Q$-sets, giving $J$.
Now assume $A$ and take a sequence in a completely normal compact Hausdorff
space. The closure of its range is separable, completely normal and compact,
hence countably tight by $J$. By $A$ it is sequential, so compactness gives
a convergent subsequence. This proves $B$. The other implication,
[$F ⇒ Hp$](first-countable.md), holds in ZFC.

The five remaining statements concern compactness of perfectly normal
countably compact spaces ($N$), sequentiality of countably tight compacta
($A$), sequential compactness of completely normal compacta ($B$),
hereditary paracompactness of completely normal Corson compacta ($Hp$)
and $\aleph_1$-collectionwise Hausdorffness of normal first-countable
$T_1$ spaces ($F$). See the [definitions](../universe-properties.md#fourteen-properties-without-a-known-translation).

Assuming GCH, the rules fix ~L, ~K, T, J, ~V, I, ~Mp, ~Al, ~Tr.
A ⇒ B now follows and is undecided without the assumptions.

The rules imply 2 of the 20 implications. Countermodels refute 14, leaving 4 undecided.

Read from row to column. Y means implied, a number identifies a countermodel and ? means undecided. The diagonal is omitted.

| ⇒ | N | A | B | Hp | F |
|---|:---:|:---:|:---:|:---:|:---:|
| N | — | ? | ? | 2 | 2 |
| A | 3 | — | Y | 2 | 2 |
| B | 3 | ? | — | 2 | 2 |
| Hp | 1 | 1 | 1 | — | ? |
| F | 1 | 1 | 1 | Y | — |

Each string uses the column order above. A question mark leaves that property unspecified.

| No. | Signs | Countermodel |
|---:|---|---|
| 1 | `---++` | `TopologyByExample.Forcing.RandomTrees.IdealChains.exists_gch_ranked (realised_continuumHypothesis_souslinHypothesis)` |
| 2 | `+++--` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_ladder_points` |
| 3 | `-++??` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_points_noncompact` |

The same entries result if we assume CH alone. Agreement on the
undecided entries records a gap in our knowledge. We have no proof that
the two assumptions give exactly the same implications.

In fact the first two models already give opposite values of all five
properties. The [second model](../../../lean/TopologyByExample/Forcing/LadderChains/Result.lean)
combines three point principles with ladder uniformisation. The point
family principle gives $N$. The two free sequence principles give $A$,
and $J$ gives $B$ in conjunction with $A$. Uniformisation gives
$¬Hp$ and $¬F$. Thus one construction accounts for six counterexamples
in the table. The [terminal path construction](terminal-paths.md)
adds the counterexamples to $A ⇒ N$ and $B ⇒ N$.

The combined construction assigns different stages of a single
countable support iteration to the three tasks. At designated limits
handle point families. At other limits start two successive stages
for a far relation. Use double successors to uniformise ladder
colourings. [Tagging the names](../../../lean/TopologyByExample/Forcing/LadderChains/Book.lean)
ensures each request occurs arbitrarily late at the right kind of stage.
For the [fusion argument](../../../lean/TopologyByExample/Forcing/LadderChains/Fusion.lean)
use heights outside the stationary set carrying the ladder system.

The distinction between CH and GCH matters in the proofs.
The [point and compactness iterations](../../../lean/TopologyByExample/Forcing/NoNewReals/GCH.lean)
preserve GCH by their size and chain condition, together with the fact that
they add no countable sets of ground elements. For ladder uniformisation
one can instead [restore GCH](../../../lean/TopologyByExample/Forcing/PowerCollapse/GCH.lean)
after the iteration. Set forcing over a model of GCH leaves GCH true above
some cardinal. Collapse a sufficiently high successor to $ℵ₂$ without
adding sequences of length $ω₁$. This keeps CH, the ladder uniformisation
and the required tree information.

## Conjunctions of the thirteen exact properties

Here are all the minimal additional hypotheses of this form that give
an implication while leaving both its endpoints undecided by the rules.
Each alternative in the middle column works on its own. See the
[translations](../universe-properties.md#thirteen-properties-with-exact-translations)
for the codes. A tilde denotes negation.

| Implication | Each alternative suffices | Without assumptions |
|---|---|---|
| A ⇒ B | `BN` or `E` or `X` | undetermined |
| Hp ⇒ J | `~M` or `~O` | refuted |
| I ⇒ J | `D` or `~M` or `~Me` or `Pa` | undetermined |
| I ⇒ T | `D` or `~M` or `~Me` or `Pa` | undetermined |
| T ⇒ J | `D` or `~Hu` or `~M` or `~Me` or `Pa` | refuted |

For each of the eighteen alternatives there is a model of the hypothesis
with the premise true and a model of it with the conclusion false. Thus
neither endpoint is fixed. The [unconditional table](pairs.md#the-implication-table)
supplies the countermodels for the two strict strengthenings.

* For $T ⇒ J$, either $\mathfrak b=\aleph_1$ or $\mathfrak s=\aleph_1$
  suffices. In either case $T$ forces $2^{\aleph_1}>\mathfrak c$, which gives $J$.
* For $Hp ⇒ J$, assume there is a Souslin tree, or a nonmeagre set of
  reals of size $\aleph_1$. Under either assumption an uncountable $Q$-set
  would give a completely normal Corson compactum failing hereditary
  paracompactness. Thus $Hp$ gives $E$, hence $J$.
* Assuming $\mathfrak s=\aleph_1$, failure of CH contradicts $I$.
  Hence $I$ gives CH, and with it both $J$ and $T$.
  Each of $¬M,¬Me,Pa$ implies $\mathfrak s=\aleph_1$.
* For $A ⇒ B$ it suffices to have $J$, as above. Each of CH,
  $2^{\aleph_1}>\mathfrak c$ and the absence of uncountable $Q$-sets
  gives $J$.

The scope of the calculation is the [checked rules](../universe-theorems.yaml).
Suppose a conjunction $H$ of signed exact properties leaves $P$ and $Q$
unfixed, and gives $P ⇒ Q$. A minimal exclusion contained in
$H ∧ P ∧ ¬Q$ must use both $P$ and $¬Q$. Conversely each such exclusion
gives a sufficient condition minimal under deletion. Filtering the
[221 prime implicates](basis.md) this way gives exactly the table above.
No conjunction of two or more exact literals is needed.

## Other examples

Here are four more strict strengthenings. In each case there are models
of the assumption with the premise true, others with the conclusion false,
and countermodels to the implication without the assumption.

* Under $\mathfrak t=\mathfrak c$ ($TC$), each of $L,K,Tr$ implies $N$.
  Each premise rules out CH. Consequently $\mathfrak t>\aleph_1$,
  which gives $N$. For $K$, the [countermodel](higher-paths.md)
  has $\mathfrak t=\aleph_1<\mathfrak c=\aleph_2$.
* Under [the small hitting subfamily principle](../../../lean/TopologyByExample/Theorems/HittingPrinciples.lean)
  ($HS$), $K ⇒ Al$. Indeed $K$ gives $\mathfrak b>\aleph_1$.
  Together with $HS$ this gives $Al$.

Under $\mathfrak t=\mathfrak c$ we also get $F ⇒ I$ because $F$
under this assumption forces CH. This implication has an unconditional countermodel,
but we lack a witness to $¬I$ under $\mathfrak t=\mathfrak c$.
The assumption might already give $I$.

## Reproduction

Run these commands at the repository root.

```sh
uv run python -m topology_by_example.universes pairs --assume GCH
uv run python -m topology_by_example.universes pairs --assume CH --csv
uv run python -m topology_by_example.universes pairs --assume '~Hu,~O'
uv run python -m topology_by_example.universes pairs --assume TC
uv run python -m topology_by_example.universes pairs --assume HS
uv run python -m topology_by_example.universes pairs --conditions --csv
```

For a countermodel one theorem must witness all of the assumptions, the
premise and the negated conclusion, directly or by the indicated rules.
For an implication the rules are applied to the assumptions and premise.
An undecided entry allows a Boolean assignment satisfying the rules but
lacks a simultaneous witness. The CSV gives the unconditional status for
comparison. The last command lists each minimal alternative separately,
with its proof references.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
