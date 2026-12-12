---
name: Choosing the subgroup
status: lean
lean: TopologyByExample.VanMill.construction
order: 10
references:
- {source: van-mill-1983-translations, locator: "§3.2, adapted diagonal construction"}
---
## Statement

The subgroup $H$ is proper in $G$. Every uncountable closed subset of $G$
meets $H$ in $\mathfrak c$ points. For each continuous $f:H\setminus A\to H$
with $A$ countable, some $S\subseteq H$ of cardinality less than $\mathfrak c$
contains at least one of $f(x)$ and $f(x)+x$ for every $x$ in the domain.

## Proof

*Coding the maps.* For each closed $F\subseteq G\times G$ and countable
$A\subseteq G$, define $g:G\to G$ by choosing a point of the vertical section
$F_x$ when $x\notin A$ and $F_x$ is nonempty. Put $g(x)=0$ otherwise.
There are at most $\mathfrak c$ such pairs by second countability and
$|G|=\mathfrak c$. This choice can be made before constructing $H$. Indeed,
the graph of any $f$ in the statement is relatively closed in
$(H\setminus A)\times G$. Taking its closure for $F$ gives $F_x=\{f(x)\}$
on the domain. The corresponding $g$ carries $H$ into $H$.

*Choosing points.* List the coded functions and the uncountable closed sets
$K\subseteq G$ in parallel over the initial ordinal of cardinality $\mathfrak c$,
repeating every $K$ continuum many times. Each $K$ has size $\mathfrak c$ by
the perfect set theorem. Start with the trivial subgroup $B$ and reserve a
nonzero point in a set $V$ to be kept outside the subgroup. Enlarge both
sets monotonically, taking unions at limits. At stage $\alpha$ each has size
at most $\max(\aleph_0,|\alpha|)$, since only finitely many generators and
reserved points are added per stage.

Adjoin a fresh $x\in K$ outside $B\cup(B+V)$. The enlarged subgroup
$B\cup(x+B)$ still misses $V$. With $B$ now denoting this enlargement, form
$$
T=\{x\in G:g(x)\notin B,\ g(x)+x\notin B\}.
$$
If $|T|=\mathfrak c$, adjoin a fresh $x\in T$ by the same rule and reserve
$g(x)$, which belongs to neither $B$ nor $x+B$. This $g$ cannot carry the
final subgroup into itself. Otherwise $B\cup g[T]$ has size less than
$\mathfrak c$ and contains either $g(x)$ or $g(x)+x$ at every $x$.

The union $H$ misses the first reserved point and contains continuum many
distinct points of every $K$. For a code representing $f$, only the second
case is possible. Intersect its small set with $H$ to obtain $S$. $\blacksquare$
