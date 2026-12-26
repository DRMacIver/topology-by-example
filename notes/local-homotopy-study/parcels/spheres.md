# Descending two-spheres

The coordinator owns the following proposed construction. The objective
is $LC$ and a basis of simply connected open sets without even one
contractible neighbourhood at a distinguished point, with compactness,
local compactness, first countability, $T_0$ and separability. To obtain
injective paths in arbitrarily small open sets take a product with the
right order interval.

## A partial order and a topology

Use points $p,r_i$ and, for each natural number $i$, four points of a
square $A_i$ consisting of two incomparable lower points below two
incomparable upper points. Mark one of the lower points $t_i$. Put $p$
below every square, $r_i$ below $r_j$ and every point of $A_j$ for
$i\le j$, and $t_i$ below every point of $A_j$ for $i<j$. Give the
resulting set the topology of upper sets that meet the chain of $r_i$
whenever they contain $p$. This condition is preserved under finite
intersections since the chain is increasing.

The sets $N_n$ obtained by deleting $r_i$ for $i<n$ form a base at
$p$. The principal upper set of any other point is its smallest
neighbourhood. It contracts to that point and is compact. Two members
of any open cover, at $p$ and $r_n$, cover $N_n$. Thus the whole space
$N_0$ is compact, with a countable basis of compact open sets. The
specialisation order is as stated since the complement of any principal
lower set is open. In particular this countable space is $T_0$.

## Contractions and spheres

For fixed $n$, take two self-maps $s$ and $c$ fixing all points except
$r_i$ for $i>n$. On these points put $s(r_i)=r_{i-1}$ and
$c(r_i)=t_{i-1}$. Both maps preserve order. A set open at $p$ pulls
back to one containing all sufficiently late $r_i$. Hence both maps
are continuous. On $N_{n+1}$ the inequalities
$$
\mathrm{id}\ge s\le c\ge p
$$
give a nullhomotopy of the inclusion into $N_n$. Two pointwise
comparable continuous maps are homotopic by jumping to the lesser
one at one endpoint of the parameter interval.

Inside $N_n$ the points $p,r_n$ and $A_n$ form the six-point model of
the two-sphere. Collapse every earlier square to $p$ and all later
squares and later $r_i$ to $t_n$, fixing the six points. This preserves
order since only $t_n$ in the $n$th square lies below later squares.
A neighbourhood of $p$ in the model contains $t_n$, so its preimage
contains the whole late chain. This gives a continuous retraction $q$,
with section $j$ given by the six displayed points. Within $N_n$ the
inequalities now read
$$
\mathrm{id}\ge s\le c\ge j q.
$$
Thus $N_n$ has the homotopy type of the model. In particular every
$N_n$ is simply connected.

Every neighbourhood $W$ of $p$, even one that is not open, contains
some $N_m$. Choose $n$ least with $r_n\in W$. Then $W\subseteq N_n$
and the six points are in $W$, so it too retracts onto the model. The
model is not acyclic, ruling out contractibility of $W$. In the product
with the right order interval $J$, a neighbourhood of $(p,0)$ contains
$N_m\times J$ for some $m$. Take the least $n$ with $(r_n,u)$ in that
neighbourhood for some $u$. The section at height $u$ and the collapse
after projection again exhibit a retraction onto the model.

For a second profile, take the open extension of this product. It is
contractible and retains the simply connected basis and $LC$. An open
contractible basis would restrict to one on the product, a contradiction.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
