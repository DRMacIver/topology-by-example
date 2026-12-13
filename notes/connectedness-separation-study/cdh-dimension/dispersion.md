# Moving closed dispersion sets

[Research handoff](README.md) · Informal argument

Assume X is a nontrivial biconnected CDH Polish space. Use the coarser
regular Hausdorff topology Y from [uniform](uniform.md). In particular for any
countable X-dense D the regular opens with X-boundaries contained in D
form a Y-base. Their X and Y closures agree. Every subspace of Y is
Lindelöf, and X-homeomorphisms preserve Y.

## Extending partitions

Let F be Y-closed, partitioned into relatively Y-clopen sets. Suppose
for each part a Y-open set containing it has been specified. We can
find disjoint Y-open regions, one for each part, containing that part
and lying in the Y-closure of its specified set, together with auxiliary
disjoint Y-open regions missing F, such that the uncovered remainder
is Y-closed and contained in D. The auxiliary regions may be required
to lie in individual members of any given Y-open cover of Y minus F.

Indeed, at each point of F choose a basic neighbourhood with closure
inside the specified set and missing the rest of F. Give it the label
of that part. At other points choose basic neighbourhoods with closures
missing F and lying in a member of the given cover, with fresh individual
labels. Use boundaries in D throughout. Pass to a countable subcover B_i.
Set C_i equal to B_i minus the union of the closures of earlier B_j.
These disjoint open cells cover off D by the least-index rule. For each
label take the Y-interior of the Y-closure of the union of its cells.
These regions are still disjoint, and satisfy the closure bounds.

For x in F take the first B_i containing it. Of the finitely many earlier
closures only those of the same label can contain x. Shrink B_i around
x to miss all earlier closures of other labels. The resulting open set
off D belongs to cells of the chosen label, so all of it lies in that
region by density. This proves the assertion, including coverage of F.

In particular any two disjoint Y-closed sets can be separated by two
disjoint Y-open sides with remainder in D, by giving the auxiliary
regions one of the two colours. Consequently any relative clopen
separation in a Y-closed F extends to one in Y minus (D minus F).

## Countable closed dispersion

There is a Y-open cover by sets with X-totally disconnected Y-closures.
Indeed take two nonempty Y-open sets with disjoint Y-closures. At least
one closure has this property by biconnectedness. Translate by homogeneity.

Apply the partition construction with F empty and this cover. The
resulting Y-closed S contained in D disperses X, since each region is
clopen in the complement and totally disconnected in the X topology.
Moreover for any Y-open W containing S and any countable X-dense E,
there is another such partition with remainder in W intersect E.
Use F = Y minus W partitioned by the previous regions, specifying the
corresponding old region for each part. The auxiliary cover uses the
same disconnected-closure condition as before. All new regions still
have X-totally disconnected closures. The construction can be repeated.

In particular one can arrange countably many pairwise disjoint such
remainders inside D with Y-closed union. Start with S as above, then
take decreasing open neighbourhoods W_n of S whose closures intersect
in S (regularity and Lindelöfness of the complement). At each step use
W_n minus all earlier remainders other than S. The union is closed by
local finiteness off S. Every nondegenerate X-connected set meets each
remainder, hence meets the union infinitely often.

Also, for U as in [local](local.md), put F equal to its Y-closure. In
Y minus (D minus F) every point of U has singleton quasicomponent.
Use the extension assertion for pairs in F, and separate any point
outside F from F by a basic neighbourhood whose closure misses F.
If F has X-totally disconnected closure, D minus F disperses X.

## A continuous family inside one closed thin set

There is a Y-closed K of empty X-interior and a continuous surjection
from K with the Y topology to Cantor space, every fibre of which disperses
X. Thus every nondegenerate X-connected subset meets K in continuum many
points. More generally K can be made disjoint from any given countable
union of Y-closed sets of empty X-interior. K is zero-dimensional in Y
since the base with boundaries in an X-dense countable set missing K
restricts to clopens on K.

To see this, cover X by Y-open sets with X-totally disconnected closures
as before. Start with the closed set K_empty = Y, with no labels on its
complement. At a node s we have a Y-closed K_s. The complement of its Y-interior
is partitioned into relatively clopen regions, each assigned a member
of the cover containing the entire region. We produce two disjoint closed
children inside K_s. At depth n require both to miss the nth forbidden
closed set, including singletons from a countable X-dense set among
the forbidden sets.

Use the extension construction on the complement of the Y-interior
of K_s, taking the current labels there. Initially this holds vacuously.
In constructing each extension require the new regions to be inside
their assigned cover members: for an old label with part P and assigned
open G, use normality to specify an open containing P with closure
inside G. Auxiliary regions are given fresh labels and cover members.
Use a countable dense set missing the forbidden set and for the second
extension also missing the first countable remainder. The two countable
closed remainders are disjoint and contained in the interior of K_s.
By normality choose disjoint closed neighbourhoods of them contained
in that interior minus the forbidden closed set. These are the children.
Keep each extension on the complement of the interior of the corresponding
child, which establishes the induction condition.

Along an infinite branch the complements of the successive closed sets
increase to the complement of their intersection. Their labels agree
and define a locally constant function there. Every label class is
contained in its fixed totally disconnected cover member. Hence the
intersection disperses X, and is nonempty by connectedness of X.
Intersecting the finite level unions gives K, with the unique branch
through each point as the required continuous map. This does not show
that the fibres are countable or zero-dimensional in X.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
