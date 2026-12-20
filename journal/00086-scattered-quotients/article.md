## Two parallel lines

Could a clopen set in the plane contain the entire vertical line at $0$
and miss the entire vertical line at $1$? With the usual topology every
horizontal line is connected, so any one of them rules this out. Suppose we
refine the topology so much that every nonempty subset has an isolated
point. Can we still use a horizontal line to rule out such a separator?

Under the continuum hypothesis a refinement from the work of
[Juhász, Kunen and Rudin](https://doi.org/10.4153/CJM-1976-098-8)
makes this possible. In the plane version, taking the ordinary closure of
a set closed in the finer topology adds only countably many points. Apply
this both to a clopen set and to its complement. Their common Euclidean
boundary is countable. Choose a horizontal line missing that boundary.
On this line the two sets have open traces in the **ordinary** topology.
So the connectedness argument still works. The choice of the line can
wait until we have seen the proposed separator.

## Choosing the line after seeing the sets

There is a ZFC construction in which the same choice works simultaneously
for any countable family of open sets. It uses points
$(\alpha,t,z)$ with a countable ordinal $\alpha$ for the rank and two
reals for the label $t$ and a code $z$. The topology makes the label
continuous. To make the space scattered, each point has a clopen
neighbourhood containing only points of lower rank besides itself.
To give it perfect normality, each open set has a continuous function
vanishing exactly on its complement.

These generators must leave room to choose the line. We want one rank
and one code such that for every set on the list the labels $t$ with
$(\alpha,t,z)$ in that set form an ordinary open subset of the real line.
The code can prescribe countably many instructions, but a neighbourhood
of a point we eventually choose might involve generators we never
anticipated.

For each input we first fix an open set of labels, its proposed trace,
that no further strengthening of the instructions can enlarge.
If a basic interval contains
a point missing from the proposed trace, we
find infinitely many lower ranks at which no finite list of extra
instructions outside a countable set of indices chosen for that rank could put the tested
part of the interval inside the given open set. We bring those countably
many indices into the construction. Later, if an unexpected neighbourhood
made the trace too large, its finitely many tests would give just such
a list at all but finitely many of the chosen ranks.

For a clopen set use the set and its complement as the list. The resulting
line lies entirely on one side. This proves that no clopen can separate
two whole fibres of the label map, even though clopens form a base.

## Prescribing the points clopens cannot distinguish

Collapse the fibre at $0$. The result is totally separated, yet the
collapsed point has no clopen neighbourhood base. Collapse the fibres
at $0$ and $1$ separately and the two resulting points have exactly the
same clopen neighbourhoods. These perfectly normal scattered examples
answer the questions TBE-OP-4504 and TBE-OP-4505 of *Topology by Example*.
The first also answers TBE-OP-1371, the question with complete normality
motivated by [Solomon](https://doi.org/10.1112/blms/8.3.239) and by
Juhász, Kunen and Rudin.

The points with the same clopen neighbourhoods as a given point form its
*quasicomponent*. We can prescribe a whole quasicomponent, including its
topology. Start with any nonempty perfectly normal Hausdorff space $S$.
For each pair of points attach a copy of the construction by identifying
its two fibres with those points. A clopen distinguishing the points
would separate the fibres in their copy.

The paper shows how to extend a continuous function defining a closed
set by its zeros across all the copies at once. This keeps the ambient
space perfectly normal. The resulting space contains $S$ as a closed
quasicomponent and all other quasicomponents are singletons. If $S$ is
scattered, the ambient space is scattered too.
