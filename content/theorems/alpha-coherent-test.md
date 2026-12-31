---
name: 'Testing $\alpha$-implications on coherent symmetrizable spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, symmetrizable, t1, frechet-urysohn, sigma-compact, countable-network, coherent, hyperconnected, well-filtered, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.coherent_test_iff
---
## Statement

Consider an implication between any two of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), with premise other than
$\alpha_{1.5}$. It holds for all spaces if and only if it holds for
all spaces with the following properties.

- They are [symmetrizable](../properties/symmetrizable.md),
  [$T_1$](../properties/t1.md) and
  [Fréchet–Urysohn](../properties/frechet-urysohn.md).
- They are [$\sigma$-compact](../properties/sigma-compact.md)
  with a [countable network](../properties/countable-network.md).
- They are [coherent](../properties/coherent.md) and
  [hyperconnected](../properties/hyperconnected.md).
- They fail [well-filteredness](../properties/well-filtered.md)
  and have no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

*From all spaces to the indicated class.* Restrict the implication to this class.

*From the indicated class to all spaces.* Suppose the implication fails
on some space, hence on a [countable space](alpha-countable-frechet-test.md)
$X$. Choose a point $x$ witnessing failure of the conclusion.
Write $\mathcal I_x$ for the family of sets, finite ones included, that
have only finitely many points outside each neighbourhood of $x$, and
let $A\in\mathcal I_x$ be one of the witnessing inputs, which is infinite. The
[family of lines $Y_x$](alpha-lines-with-origins.md) retains the
premise because the premise allows overlapping inputs. A selection
on sets of origins would still give one in $X$, including for
disjoint inputs, so the conclusion fails. We check the remaining
properties.

*Symmetric balls.* Choose an injection $i:X\to\mathbb N$ and a
labelling $t\mapsto A_t$ of $\mathbb R$ by members of $\mathcal I_x$
with each label dense, as in the [sober test](alpha-symmetrizable-test.md).
At level $n$ use the ordinary balls of radius $1/(n+1)$ within each
line. Join $(b,t)$ symmetrically to $(c,s)$ whenever
$$
c\in A_t,\qquad i(c)\ge n,\qquad |s|<1/(n+1).
$$
The balls decrease to their centres. At $(b,t)$ the reverse
pairs disappear once $n>i(b)$. For an open neighbourhood of
$(b,t)$ take $n$ still larger so the ordinary ball fits, the
interval at zero lies in the common interval for $A_t$, and the
finite exceptional indices have smaller $i$-values. This gives
a ball inside the neighbourhood. Conversely, a nonempty set
containing a ball at every point has open traces. In any nonempty
trace every label occurs, so a ball there supplies the common
interval on all but finitely many lines indexed by that label.
Hence the space is symmetrizable and [therefore $T_1$](symmetrizable-implies-t1.md).

*Sequences.* Suppose $(a,r)$ belongs to the closure of $S$. If
$r\in\overline{S_a}$ in the usual topology, choose a sequence on
this line. Otherwise some $B\in\mathcal I_x$ has the property that
each interval at zero meets $S_b$ for infinitely many $b\in B$.
Indeed, if this failed, the set with traces
$\mathbb R\setminus\overline{S_b}$ would be an open neighbourhood
of $(a,r)$ missing $S$. Choose distinct $b_n\in B$ and points
$t_n\in S_{b_n}$ tending to zero. The common interval condition
gives $(b_n,t_n)\to(a,r)$.

*Size and compactness.* The countably many usual bases on the lines
together give a countable network, and compact intervals on them
give a countable compact cover. By the
[compactness criterion](compact-lines-with-origins.md), each
compact $K$ has compact traces, and $K\setminus U$ meets only finitely
many lines for every nonempty open $U$. Both conditions survive intersection of two
compact sets since the traces are compact in the Hausdorff line.
This proves coherence.

*Common limits.* Every nonempty open set contains almost all members
of $D=A\times\{0\}$. Thus any two nonempty open sets meet and every
subset of $D$ is compact. The cofinite subsets of $D$ form a filtered
family of nonempty compact saturated sets with empty intersection,
contradicting well-filteredness. Finally, every nonempty open set
contains an interval on a line. Any countable deletion therefore
leaves every nonempty open intersection nonempty. The remainder
is hyperconnected with more than one point, so it cannot be totally
disconnected. $\blacksquare$
