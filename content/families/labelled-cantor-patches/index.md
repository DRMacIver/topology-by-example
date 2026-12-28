---
name: Labelled Cantor patches
parameters: 'a nontrivial countable first countable Urysohn space $Y$, coherent patches over Cantor space and a closed carrier retaining $\mathfrak c$ full fibres'
conditions:
  - id: rich
    statement: 'the ambient patches admit simultaneous selections for every eligible request'
    lean: 'D.system.Rich'
  - id: label-regular
    statement: 'the label space $Y$ is regular'
    lean: 'RegularSpace Y'
  - id: label-nonregular
    statement: 'the label space $Y$ is not regular'
    lean: '¬RegularSpace Y'
  - id: label-submetrizable
    statement: 'the label space $Y$ is submetrizable'
    lean: 'TopologyByExample.SubmetrizableSpace Y'
  - id: label-obstruction
    statement: 'the label space $Y$ is not submetrizable'
    lean: '¬TopologyByExample.SubmetrizableSpace Y'
  - id: sampled
    statement: 'the carrier is the closure of a countable set'
    lean: 'D.Sampled'
  - id: large-sample
    statement: 'a separable subspace of the carrier contains a discrete set of cardinality $\mathfrak c$'
    lean: 'D.LargeSample'
  - id: many-isolated
    statement: 'the carrier contains $\mathfrak c$ isolated points'
    lean: 'D.ManyIsolated'
lean:
  binders: '(Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y] [T25Space Y] (D : TopologyByExample.FibrePatches.Carrier Y)'
  space: TopologyByExample.FibrePatches.Carrier.Space D
  module: TopologyByExample.Spaces.FibrePatchResults
forms:
  subject: a space of labelled Cantor patches
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.2 and the paragraph following it, author copy pp. 4–5'
    note: 'The theorem concerns a zero-set diagonal. The paragraph asks about replacing it with a regular Gδ diagonal. The labelled patches give an independent construction for this question.'
---
## Definition

Let $C=2^{\mathbb N}$ be Cantor space and let $Y$ be a countable,
first countable Urysohn space with at least two points. On the set
$X=C\times Y$ write $p(a,y)=a$ for the **code** and $q(a,y)=y$
for the **label**. Write $[a|m]$ for the cylinder of all codes agreeing
with $a$ on their first $m$ entries.

A **patch** at $x$ is a countable set $P_x\subseteq X$ containing
$x$ on which $p$ is injective. Require $p[P_x]$ to be compact and
the corresponding function from codes to labels on $p[P_x]$ to be
continuous. Require also that whenever $z\in P_x$, some cylinder $V$
about $p(z)$ satisfies
$$
P_x\cap p^{-1}(V)=P_z\cap p^{-1}(V).
$$
Give $x$ the neighbourhood base of **cuts**
$P_x\cap p^{-1}([p(x)|m])$. A space of the family is a closed
subspace $K$ of $X$, called the **carrier**, with $\mathfrak c$
full fibres. A code $a$ gives a full fibre if $\{a\}\times Y\subseteq K$.

Fix decreasing open neighbourhood bases $U_n(y)$ in $Y$. A **request**
specifies two labels $y_0,y_1$ and rows of pairs
$(x^0_{ni},x^1_{ni})$ for $n,i\in\mathbb N$, where
$q(x^b_{ni})\in U_n(y_b)$. It is **eligible** if there are injections
$g_0,g_1:C\to C$ such that, for every $t\in C$,
$(g_0(t),y_0)\ne(g_1(t),y_1)$ and
$$
(g_0(t),g_1(t))\in
\bigcap_n\overline{\{(p(x^0_{ni}),p(x^1_{ni})):i\in\mathbb N\}}
$$
in $C^2$. The system is **rich** if every eligible request admits
a choice of one column $i_n$ in each row and two distinct points
$(a_0,y_0),(a_1,y_1)$ with
$$
x^b_{n i_n}\longrightarrow(a_b,y_b)\quad\text{in }X,\qquad
p(x^b_{n i_n})\ne a_b\quad(n\in\mathbb N,\ b=0,1).
$$

## Description

Every carrier has a [regular $G_\delta$ diagonal](results/regular-diagonal.md).
Its [compact clopen patches](results/coordinates.md) give
[local metrizability](values/locally-metrizable.md).
In a rich system even the [square has countable extent](results/square.md).
Two [tests on the label space](results/criteria.md) determine
whether the carrier is submetrizable and whether it is normal.

The [construction](results/realisations.md) works for every such $Y$
and gives both separable and nonseparable carriers. With
[binary labels](../../spaces/labelled-patches-binary-sample/index.md)
the carrier is ultranormal. Labels in
[Roy's lattice subspace](../../spaces/labelled-patches-punctured-sample/index.md)
give a submetrizable carrier that fails countable paracompactness.
With [upper lattice labels](../../spaces/labelled-patches-upper-sample/index.md)
even the separable carrier [fails to be submetrizable](results/counterexample.md).
