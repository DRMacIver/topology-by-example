---
name: Regular spaces of countable spread under PFA
kind: implication
hypotheses: [regular, countable-spread]
conclusion: hereditarily-lindelof
axioms: [pfa]
status: lean
lean: TopologyByExample.NoS.pfa_regular
lean_proof: "TopologyByExample.NoS.pfa_regular (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
- source: yorioka-2012-s-spaces
  locator: Slides 12–15
  note: Todorčević's proper forcing argument excluding S-spaces.
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[regular](../properties/regular.md) space of
[countable spread](../properties/countable-spread.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

We give a version of Todorčević's proof using the properness game.
Suppose some subspace has an open cover with no countable subcover.
Choose a point $x_i$ and an open neighbourhood at each $i<\omega_1$,
always choosing the point outside the earlier neighbourhoods.
Regularity gives closed neighbourhoods $W_i$ inside these open sets.
Thus $x_j\notin W_i$ for $j>i$.

Arrange requests $F_i$, finite sets of ordinals below $\omega_1$, so each
finite set occurs uncountably often. Shrink $W_i$ to a closed
neighbourhood $V_i$ of $x_i$ missing every $W_j$ with $j\in F_i$ and $j<i$.
Put $U_i=\{j:x_j\in V_i\}$. Two properties will suffice.

* For each finite $F$, arbitrarily late $U_i$ miss $F$.
* Each uncountable $A\subseteq\omega_1$ has a countable subset escaping
  every finite union of the $U_i$. Otherwise choose successive indices
  from $A$. Cover the previously chosen indices by finitely many $U_i$
  and choose the next index above all their indices and all earlier
  choices. The corresponding point lies outside the finite union of
  closed neighbourhoods that covers its predecessors. Intersect its
  complement with the interior of the point's own closed neighbourhood
  to isolate the point. This gives an uncountable discrete subspace.

We seek an uncountable set of indices on which no earlier index belongs
to any later $U_i$. The interiors of the $V_i$ would then isolate the
corresponding points. Here are details of the forcing.

Call a relation on lists *large at length zero* if it contains the empty
list. At length $k+1$ require uncountably many first entries with a
remaining relation large at length $k$. A countable record stores
ordinals, relations on finite lists of ordinals and codes of earlier
records. The code of a record determines the record, so a countable set
of ordinals and codes describes only countably many finite lists of
ordinals with records. For every stored relation, every prefix from the record and
every remaining length, consider the possible next entries leaving a
large relation at that length. Store all these entries if there are
countably many. Otherwise store a countable sample as in the second
property above. Thus any stored large relation has a list of the required
length in the record avoiding any prescribed finite union of $U_i$.
Choose one entry at a time.

Conditions are finite lists of increasing indices. Each index carries
a record as above containing only ordinals below it. For $i<j$ in a
condition require $i\notin U_j$ and require the record at $j$ to
contain $i$, the code of its record and all entries of that record.
Extensions preserve all marked indices. A countable record can be
closed under the requirements by countable iteration. The first
property therefore lets us add an index above any prescribed bound.

To see properness, start with the records, codes and indices in the
initial condition. At each round close the data gathered so far under
one more step of the countable requirements. For every dense set
already played and every finite condition whose codes and indices have
been gathered, store the relation of lists that can supply the new
indices of an extension in that dense set. For each such list drawn
from the ordinals already gathered, include the data of one witnessing
extension. Respond with the countable set of conditions whose codes
and indices have now been gathered.

The union $M$ of all rounds satisfies all the requirements, since
each use requires only finitely many inputs. Append an index carrying
$M$ to the initial condition. Fix any dense set played, and extend any
stronger condition into it. Split the result just before the index
carrying $M$. The earlier part has all its data in $M$. Its relation
for this dense set is large at the length of the remaining list.
Indeed, work backwards along that list. The current index has the
relation and the preceding entries of the list in its record. If the
possible next entries formed a countable set, the current index would
belong to its own record.

Choose a replacement list in $M$ avoiding every $U_j$ from the remaining
list. Its stored witness is compatible with the extension. All new
indices of the witness avoid the required sets, and their data belong
to $M$ and hence to each later record. This proves predensity for every
round. The Proper Forcing Axiom now gives a filter meeting the
$\omega_1$ dense sets requiring indices above each bound. Its indices
give the required uncountable discrete subspace. $\blacksquare$
