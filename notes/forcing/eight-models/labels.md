# Labels for the splitting family

In the two $Q$-set models with $\mathfrak s=\aleph_1$ we make a
preparation before [choosing the patterns](supports.md). At each
ultrafilter we will label the germs of variable-valued functions.
The labels serve as variables at which to evaluate signs in
[the polynomial argument](polynomials.md). We want the limit sign
to be the sign at the label. The sign assignments are fixed before
the iteration, so we need both a uniform way to name a germ and a
way to impose the requirements for a countable model in one step
of the construction of the ultrafilter.

## A preparation for countable models

Still in the original ground model with $\kappa=\omega_2$, fix a
large elementary substructure $\mathcal H$ of some $H(\theta)$ of
size $\kappa$, containing $\kappa$, all ordinals below it and closed
under countable sequences. This uses $\kappa^\omega=\kappa$.
Include a well-order, Skolem functions, surjections
$e_\beta:\omega_1\to\beta$ for $0<\beta<\kappa$, fixed enumerations
of countable ordinals, and injective coding of finite tagged tuples
of ordinals below $\kappa$ into $\kappa$, with decoding. Include
all the initial constructions.

A row indexed by $\alpha<\omega_1$ can be blank or consist of the
following data.

* $H_\alpha$ is the transitive collapse of a countable elementary
  substructure of $\mathcal H$, with $\omega_1^{H_\alpha}=\alpha$.
  Write $\kappa_\alpha=\kappa^{H_\alpha}$.
* $c_\alpha$ assigns to each key in $\kappa_\alpha$ a finite table.
  A table gives signs for tuples of binary strings of a specified
  finite length and arity, with a fixed default for any other input.
  All such tables form a countable set.
* $p_\alpha:\kappa\to\kappa_\alpha$ is a map.

A forcing condition specifies countably many rows, giving only
countable partial maps for the $p_\alpha$. Extend by adding rows
and extending partial maps. This is countably closed, has size at
most $\kappa$, and has the $\kappa$-chain condition. For the latter,
thin to the same rows, structures and tables by CH, and use a
$\Delta$-system for the partial functions with identical values
on the root. The countable structures here are the collapsed ones
with a countable language, so the CH bound applies.

Use this forcing followed by the coherent preparation. For the
[models used in the induction](extensions.md#models-and-generic-objects)
we may now require the following. Start with a countable $M_0$
in the original universe containing $\mathcal H$ and all relevant
names. Let $M$ be its extension by the two preparations, and
$\alpha=M_0\cap\omega_1=M\cap\omega_1$. Require
$$
 H_\alpha=\text{collapse of }M_0\cap\mathcal H,\qquad
 p_\alpha| (M_0\cap\kappa)=\text{that collapse map on ordinals},
$$
and $c_\alpha$ generic over the collapse of $M$ for finite partial
assignments of tables to the internal keys.

In fact meet the dense sets in $M_0$ for both preparations and the
pattern, in their countably closed presentation. This fixes the model
traces and gives the required pattern. The sequence used no condition
mentioning row $\alpha$, since all rows of a condition in $M_0$ have
lower indices. At the lower bound prescribe that row as indicated,
choosing the table sequence over the now fixed countable collapse.
The coding functions agree under the two collapses on the indicated
ordinals. This proves that such $M$ exist containing arbitrary prescribed
parameters in the prepared universe. We call them good models. The
argument works at any length of the coherent preparation. One can
equally use a product for the two preparations, since no countable
sequences are added.

## Variables and signs

There are base variables indexed by $\omega$ and other variables
consisting of an ordinal key $\lambda<\kappa$ and a finite ordered
tuple of distinct vertices. The key codes a stage $i<\kappa$, the
guide at that stage (a stem in the case of a fan), and further ordinal
data specified below. Reserve disjoint types for all these codes.
Use all syntactically possible keys, allowing also ones never used.
In the actual model the vertices are in $U$. For $n$ extra vertices
allow those $n$ points too. Thus in $N_i(x)$ the pool consists of
old model vertices and the entries of $x$. The extra points are
parameters and need not belong to the model's old $U$.

Write $I_{\ge i}$ for the base variables together with the variables
tagged by stages at least $i$. A guide at $i$ will take germs of
variables in $I_{\ge i+1}$ to variables in $I_{\ge i}$. For a fan
at stem $t$ allow also input variables tagged at $i$ by **proper
extensions** of $t$. This ensures a fresh label for a nonconstant
germ cannot be any of the input variables.

At row $\alpha$, pack into a key the ordinal key of a variable, the
length of its tuple, and the positions and indices of the entries
belonging to $U_{<\alpha}=\{u_\nu:\nu<\alpha\}$. Apply $p_\alpha$
to the packed key. Read the table of $c_\alpha$ there on the initial
segments, at its specified length, of the remaining entries in order.
For base variables use separate keys and the empty tuple. On blank
rows use arbitrary signs. Denote the resulting sign assignment by
$z_\alpha$. The proposed splitting family consists of
$$
 Z_\alpha=\{j\in\omega:z_\alpha(j)=1\}\qquad(\alpha<\omega_1).
$$

The additional induction statement at each cut $i$ in a good model
is [(5)](polynomials.md#the-inequality) for $z_\alpha$ on $I_{\ge i}$
for all the test sequences in $N_i(x)$, for each finite tuple $x$
as in the [extension property](extensions.md). We use actual ordinal
labels when evaluating the signs.

### Why the initial step works

At cut zero the keys needed for a sequence are covered by a countable
set in the collapsed $M$, since $J^n$ is ccc. On any such infinite
set the table assignment is an ordinary Cohen generic and remains
so over the extension by $J^n$. Here is the preservation argument.
One may use binary Cohen strings, since the sequence of lengths of
runs of zeros between ones codes a sequence of integers on the dense
$G_\delta$ of strings with infinitely many ones. Enumerate the tables
by integers.

For a $J^n$-name for a dense open set of binary Cohen strings, take
a name for a table at each $a$ giving every string of length at most
$a$ an extension in that dense open set. Below an arbitrary condition
bound the lengths in these tables by an old increasing function,
using the Sacks property. For $k\ge1$ group $k$ tables, starting
at an index at least $k$ and taking each index past the length bound
at its predecessor. Apply the Sacks property again to the codes of
the groups with width $k$. Discard candidates violating the bounds.
Starting at any string of length at most $k$, use the first table
of the first candidate, then the second table of the second candidate,
and so on. At some step the actual candidate occurs, so the final
extension is forced to belong to the dense open set. These old
extensions form a dense family. This proves the preservation assertion
inside the collapsed model, since the initial condition was arbitrary.
Finite sets of keys can be enlarged to infinite ones.

In this argument the packing on the model keys is exactly the
internal packing by the choice of the row. For a fixed $x$, each
key is used by only finitely many variables in the model with $x$,
since the remaining list is a subtuple of $x$ in some order. Every
finite prescription on variables whose keys have not been assigned
can be met by assigning tables. Use sufficiently long prefixes of
the distinct entries of $x$ to distinguish the finitely many inputs
at any one key.

Consequently (5) holds initially. Fixing finitely many tables fixes
only finitely many relevant signs. In expectation over the other
independent signs only monomials on those fixed variables contribute,
and their nonconstant coefficients tend to zero by (6). At an
arbitrarily late index approximate the polynomial uniformly by a
finite restriction, attain at least its conditional expectation
on those finitely many variables, and choose the additional tables
accordingly. This proves density of the requirements for (5), for
every rational error and every tail, on the countable set of keys
in question.

## Canonical labels

Fix an ultrafilter $D$ to be constructed at cut $i$, with a guide
in the model. Work first in $W_i$. We describe the assignment
$\Lambda_D$ in [the polynomial transfer](polynomials.md) and how
to have its values available while constructing $D$. Use the three
presentations of [the guide lemma](guides.md), with $s$ the input.
For a map $f(s)$ to admissible variables return the variable itself
if its germ is constant. For a nonconstant germ we assign a fresh
variable tagged by $i$ and the present guide. The remaining data
are defined in two steps.

We need the following level of uniformity. For a Borel family
$f(u,s)$ the ordinal part of the range is covered by a common
countable old set, and the vertex entries are among the coordinates
of $u$ and a fixed countable list of constants from $U$. The choice
among these is Borel. This is a convention on the input families.
In particular a moving additional vertex $s$ at a $C_k$ step is
not available as an old variable entry. The convention suffices for
all names with values in the indicated variable sets, by countable
antichains, as made precise below.

### Compressing the ordinal part

Include base variables as a separate type of ordinal with empty tuple.
For the ordinal part $\lambda(s)$ take the least $\beta$ such that
$\lambda<\beta$ modulo $D$, and then the least $\xi<\omega_1$ such
that $\lambda\in e_\beta[\xi]$ modulo $D$. Both exist by the countable
cover. On this latter large set replace $\lambda$ by its least preimage
under $e_\beta$, recoded as an integer using the enumeration of $\xi$.
Carry the vertex part unchanged there. Default to zero and empty
elsewhere. Two germs agree exactly when $\beta,\xi$ agree and these
normalized maps agree modulo $D$. This applies also if the ordinal
part alone is constant.

For a countable old cover $g:\omega\to\kappa$ of the ordinal range,
$\beta$ belongs to the countable closed set
$$
 K_g=\overline{\{g(n)+1:n\in\omega\}}\subseteq\kappa.
$$
Indeed the test is that the successor of the value be at most the
bound. For each candidate $\beta$ a similar countable closure of
successors of least preimages covers the possible $\xi$. Thus the
choices use just countably many numerical tests on the given family,
Borel by $\Phi$.

In a good model take $g$ in $M_0\cap\mathcal H$. The collapse map
takes $K_g$ order-isomorphically to the corresponding closure for
the compressed $g$. These countable sets have enumerations in the
models and the closure calculation is absolute. All the least
preimages for the covered ordinals lie below $\alpha$ and are fixed.
Thus the calculation on compressed codes gives exactly the compressed
$\beta$, the same $\xi$ and the very same normalized tests. This holds
for any current choices from the old cover. The current function $f$
need not be old.

### A canonical finite tuple

Enumerate by CH the normalized Borel families $H_\rho(v,s)$ for
$\rho<\omega_1$, using integer outputs and finite vertex tuples
with the convention above. Tuple length may vary. The countable
lists of vertex constants are part of the codes. Arrange that at
step $\rho$ of the ultrafilter construction all equality tests
modulo $D$ within this family and with each previous family are
decided, with Borel answers for all parameters, by the guide lemma.
For tree families use a common level.

Take the first family representing a given normalized germ. In that
family fix a countable infinite $D_\rho\subseteq U$ hitting sections
for its equality test in all substitutions, allowing identifications
and further finite inequalities. If $v,w$ give the same germ, any
entry of $v$ outside $D_\rho$ and absent from $w$ can be replaced
throughout $v$ by an element of $D_\rho$ while retaining equality
with $w$. Thus among the sets of entries of a presentation outside
$D_\rho$ there is a least one under inclusion. Indeed one can
intersect any two, and the sets are finite. List this least set
in increasing lexicographic order. Choose the first pattern, in a
fixed enumeration using the list and $D_\rho$, presenting the germ.

For a fixed input family these choices are Borel. In testing for a
presentation in an earlier family one need search only the input
parameters and a countable set. Use section hitting in the joint
equality predicate to replace, one at a time, any entries outside
them. From a first such presentation one can search for the least
set using only its entries and $D_\rho$, by the intersection argument.
The candidate earlier indices for a normalized family are bounded
by its own index. This proves also that only countably many fixed
constants in addition to the input parameters are needed in the
output. Principality of the full germ was tested first, by comparisons
with the countably many possible values at those parameters.

Pack $\beta,\xi$, the first family index and the pattern number
into the new ordinal key with the stage and guide, leaving the
sorted least set as the tuple part. This gives exactly the desired
injective labelling of germs. The output for each family is Borel
and again has a countable ordinal cover. In a good model at that
stage the preceding countable searches use codes in $M[G_i]$ for
an input with code there, with any additional vertices treated as
parameters. All searches therefore give the same answers if one
uses just model constants and those parameters.

### Defining the lift

As in [the quotient construction](extensions.md), define the lifted
operation by its graph in $W_i$. Pair every Borel input name on the
extra tuple with the Borel output just constructed. These pairs
define a total operation in the $C_n$ extension. Indeed every input
has a reading of this kind. Countable range covers for the ordinal
and old vertex choices come from ccc of the relevant orders. An
ordinal cover can be taken before the preparations because they
added no countable sequences. For the vertex choices one can
use ordinal indices. When taking countably many such readings use
one common cover. For the tree step take a common level, and for the
additional-vertex step use Borel readings on the joint tuple, with
the variable entries using just the indicated old vertices and first
parameters. For names specified only on part of the algebra use a
default elsewhere. Agreement of different readings and injectivity
are finite tests on the Borel families and hold on old tuples.
Hence they hold on the generic tuple, using the quotient lemma.
Use the same convention for lists of representatives and (9).

Include these names in the structures for our models. The operations
are thus available for recursion inside $N_i(x)$ without its needing
to recognize $M[G_i]$ or run an enumeration anew.

## The row step during the construction of a guide

In $W_i$ use the $\omega_1$-step construction of
[the guide lemma](guides.md), including all its requirements.
Enumerate all the real codes for numerical arrays and Borel templates,
including lists of vertex constants, tests of equality and coefficient
bounds. Process all binary tests by $\Phi$ and all normalized families
and their comparisons as above, keeping the data at their indices.
Every individual index uses only countably many Borel families.
The first-family and pattern choices for a processed normalized
family will never change.

At a limit index $\alpha$ with a nonblank row, before processing
index $\alpha$ itself, use the following additional countable list
of requests. For an ordinal guide do this only if its index is
below $\alpha$. Use stage $p_\alpha(i)$ and the internal packing
of $H_\alpha$ for the new labels.

Use every compressed ordinal cover in $H_\alpha$, together with
the previously listed Borel templates for numerical choices from
the cover and for vertex tuples. Include the earlier templates for
countably supported polynomial fields, with integer indices into such
enumerations of variables, real coefficients and fixed integer bounds
for degree and sup norm. All these templates use only real codes.
The restrictions on them are Borel tests, by finite restrictions
for the norms. In the sign requests test admissibility using the
compressed stage, guide and tagged key. Replace inadmissible values
by a base variable or the zero polynomial. This keeps every test
within the variables covered by (5) at this cut, including the
permitted descendant tags of a fan.
Compute the normalization, equality and size decisions by the
already processed numerical tests. Use the compressed ordinal codes
directly for computing the signs, packing the positions and indices
of entries from $U_{<\alpha}$ in the compressed structure and then
reading $c_\alpha$. Thus no map from compressed ordinals back into
$\kappa$ is required.

Impose the following requests on the letter, level or additional
vertex tuple $s$, for all values of the tuple of parameters.

1. For a variable map $a$, the sign at $a(s)$ equals that at the
   computed label $\Lambda_D(a)$.
2. For each field $R_s$ whose maximum absolute coefficient tends
   to zero modulo the chosen tests, $|R_s(z_\alpha)|<\delta$ for
   each positive rational $\delta$, as a separate request.

These are Borel families. The row itself has countable data in
the compressed calculation. Membership in $U_{<\alpha}$ uses just
a countable list and polynomial evaluation is a limit of finite
evaluations. More explicitly one can work from a fixed list of
syntax for taking numerical tests from the real templates, including
comparisons between any two of the countably many covers. Look up
these codes among the processed tests. For normalization use all
candidate ordinal bounds from the countable closures and process
the corresponding normalized templates this way. For testing
principality use each potential output in the support enumeration.
For polynomial size use all rational bounds. Skip families lacking
the needed data. On arbitrary rows with defects we can discard the
whole extra step. In all cases install the list only if it preserves
positive finite intersections with all earlier requests.

**Why the data are available at a good row.** Take a good $M$ with
$i$ and the guide in $M$, and $\alpha=M\cap\omega_1$. The codes
in $M[G_i]$ have exactly the enumeration indices below $\alpha$,
in the sense that all earlier entries belong to the model and
every real code in it has an earlier occurrence. The same holds
for every countable auxiliary list recorded at an earlier index.
This follows by elementarity, since $P_i$ is ccc, and includes
previous row additions. Every compressed cover in $H_\alpha$ comes
from $M_0\cap\mathcal H$. Conversely each countable list of ordinal
choices in $N_i(x)$ is covered by one from $M_0\cap\mathcal H$.
Use ccc of $\Theta_{i,n}$ in $M$, absence of new countable sequences
in the preparations and closure of $\mathcal H$. Relations between
such covers, and all the numerical tests obtained by the countable
normalization procedure, are reals in $M[G_i]$ with unchanged codes
under compression. Thus the needed tests have been processed.

A finite group of instances of requests uses model vertices as
constants and a joint tuple $x$ of distinct additional vertices.
Before taking signs all the selected fields and maps are available
in $N_i(x)$ by the Borel readings. Conversely every such internal
input has a reading on this list by the lift argument. This includes
fields computed later using the completed operation, since the
Borel codes of their readings are again in $M[G_i]$. Choices of
labels are exactly the ones computed in the row, with compressed
ordinal data, by the countable searches and the calculation with
$K_g$. Evaluation of the signs agrees by the prescribed collapse
on all the model keys.

The [finite intersection argument](signs.md) proves from (5) at
the preceding cut that the additional step therefore succeeds at
every good row. This proves precisely the two external hypotheses
needed for [(10)](polynomials.md#commuting-with-evaluation).


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
