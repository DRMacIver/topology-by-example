# Steadiness in dendroids

For TBE-OP-1618 and TBE-OP-4008 the conclusion is the same. Given a
dendroid $X$, write $M$ for its maps homotopic to the identity, and
$K$ for the intersection of their images. In 4008 one can take a
singleton as soon as $K$ is nonempty. A proper nonempty invariant set
rules out a contraction, since every constant map on the arc-connected
space would then belong to $M$. In 4007 the extra issue is contraction
of the quotient by $K$.

## Helly and a common arc

Arc-convex subsets obey the finite Helly property. More precisely, let
a further arc-convex set $C$ meet every member of the family. To add
$A$ to a finite family replace $C$ by $C\cap A$. It still meets every
other $B$, by taking the median of points in $A\cap B$, $B\cap C$
and $C\cap A$. Compactness gives the arbitrary intersection result
for closed sets.

For a map from a compact connected space to $X$, the intersection of
the images of all homotopic maps is therefore nonempty precisely when
any two such images meet. Apply this to the identity. In the negative
case choose disjoint images $A,B$ and points $a\in A,b\in B$. The open
part of the arc $[a,b]$ outside both images is nonempty by connectedness.
Every continuum meeting $A$ and $B$ contains this part. Indeed, for
$a'\in A,b'\in B$ the arc $[a,b]$ lies in
$[a,a']\cup[a',b']\cup[b',b]$. Every point track in a homotopy between
the maps is such a continuum. Thus every point can be moved to every
point of a common nondegenerate arc by maps in $M$.

This gives restrictions on a possible counterexample. On a noncontractible
dendroid neither of the disjoint images can be locally connected, since a
locally connected subcontinuum is a dendrite. A cut point separating the
two images would also give a contraction. Paste the identity on one
closed side to the constant map on the other. The resulting map is
homotopic to its composition with either of the original maps.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
