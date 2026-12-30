---
name: Rudin's nonmetrizable manifold
cross_ids:
  pi-base: S000197
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RudinManifold.Space
  module: TopologyByExample.Spaces.ChartDimension.Results
references:
  - {source: pi-base, locator: S000197}
  - {source: rudin-1990-two-manifolds, locator: "§1, pp. 138–140"}
forms:
  subject: Rudin's nonmetrizable manifold
---
## Definition

Write $J=(0,1)$, $A=J\times J$ and $B=J\times(-1,0)$. The underlying set of
**Rudin's nonmetrizable manifold** is $M=A\cup B$. Collapse $B$ vertically
onto the axis by putting $p(x,y)=(x,\max(y,0))$. For $E\subseteq M$ write
$$
D(E)=\{x\in J:(x,0)\in\overline{p(E)}\},
$$
where the closure is Euclidean.

Besides the inclusion of $A$, use a chart $f_a:A\to M$ for each $a\in J$.
All charts preserve the first coordinate and $f_a(a,y)=(a,-y)$.
A set is open in $M$ if its inverse image under each of these maps is open
in the ordinary square. This gives a topology because inverse images
preserve arbitrary unions and finite intersections. The charts are chosen
so that certain countable sets accumulate at $(a,-1/2)$.

### Choosing the centres

Use two kinds of requirements, listing countable sets by sequences with
repetitions allowed.

* For $G\subseteq A$ with $D(G)$ uncountable, the target is $D(G)$.
* For $H,K\subseteq B$ with $D(H)\cap D(K)$ uncountable, the target is
  $D(H)\cap D(K)$.

Well-order the requirements so that each has fewer than $\mathfrak{c}$
predecessors. This is possible because there are at most $\mathfrak{c}$
sequences. For each requirement choose a new irrational centre $a$ in its
target approached from the left by points of that target. Avoid all
abscissae occurring in the sequences of this and earlier requirements.
Every target is an uncountable closed subset of $J$, hence has size
$\mathfrak{c}$. Only countably many points of a target are isolated from
the left, since the gaps immediately to their left are disjoint.
The other exclusions remove fewer than $\mathfrak{c}$ points at each step.

### Defining the charts

At centres without a requirement put
$$
f_a(x,y)=\left(x,\tfrac12|x-a|(y+1)\right)\qquad(x\ne a).
$$
Now proceed in the chosen order. At every stage use this same formula for
$x>a$. Write $Z_a$ for the set of $x$ whose whole fibre maps into $B$.
All other fibres map into $A$.

For an upper requirement choose $(z_n,t_n)\in G$ with $z_n$ strictly
increasing to $a$ and $t_n<2^{-n-1}$, starting at $n=0$. Put
$$
f_a(z_n,y)=(z_n,t_n(y+1/2)).
$$
Keep the height constant to the left of $z_0$ and interpolate it linearly
in $x$ between successive $z_n$ for each fixed $y$.

For a lower requirement choose $(z_n,-t_n)$ alternately from $H$ and $K$,
starting with $H$, again with $z_n$ strictly increasing to $a$. Both kinds of
selection are possible by approaching the centre from the left in its target
and then approximating those axis points by the indicated sets after collapse.
Each $f_{z_n}$ is already defined by the exclusions in the choice of centres.

Choose disjoint strips with
$$
0=w_0<z_0<v_0<w_1<z_1<v_1<\cdots<a.
$$
Choose all endpoints except $w_0$ in $J$ outside $Z_{z_n}$ for their respective strips
and make the collapsed heights of $f_{z_n}$ less than $2^{-n}$ throughout
$[w_n,v_n]\cap J$. On this strip put
$$
f_a(x,y)=f_{z_n}(x,e_n(y)),
$$
where $e_n$ is the increasing piecewise linear homeomorphism of $J$
taking $1/2$ to $t_n$ and linear on each half. Interpolate the heights
linearly across the gaps as before.

The strip choices are possible by induction. Each $Z_a$ is countable,
since only the central fibre and countably many pieces of earlier supports
can occur. As $x$ approaches any point of $Z_a$, the collapsed heights tend
to zero uniformly in $y$. Away from $a$ this follows from the copied chart
on a strip with upper endpoints. At $a$ it follows from the geometric
bounds and the formula to the right. For the first strip the bound is
automatic. These same formulas make $p\circ f_a$ continuous, including at
each join.

## Description

The [plane charts](locally-n-euclidean.md) give a
[normal Hausdorff](normal-hausdorff.md), [separable](separable.md) space
which is [not metrizable](metrizable.md).
The [fundamental group](results/fundamental-group.md) is free of rank
$\mathfrak c$, and all higher homotopy groups vanish.
It has [covering dimension two](results/dimension.md) and can be
covered by three zero-dimensional subspaces, the least possible number.
