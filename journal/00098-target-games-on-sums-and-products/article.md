When a player can consult two covers, which two should they be?
Three games on the same product give different answers. For finite
and compact targets, which earlier cover the player may consult can
determine whether a winning strategy exists.

Take the Fortissimo space $L$ on the countable ordinals. The ordinals
are isolated. The neighbourhoods of the extra point are exactly the
sets containing it whose complements are countable. Form the cylinder
$L\times[0,1]$. In each game the first player offers a cover every
turn. The second player wants the selected sets to cover the same
targets as the offers.

* **Points.** Finitely many choices per turn suffice using the two
  most recent covers. The current cover alone does not suffice. Single
  choices can fail even with the entire sequence visible.
* **Finite sets.** Each finite set must lie in a single member of a
  cover. Finitely many choices still suffice with two covers visible,
  provided one can specify which earlier cover to consult at each
  turn. The two most recent covers no longer suffice. Single choices
  can still fail with the entire sequence visible.
* **Compact sets.** Now each compact set must lie in one member.
  The same two prescribed covers suffice even for a single choice.
  The two most recent covers still fail even for finite choices.

In each case the player also knows the turn number. For finite and
compact targets the offers must exclude the whole space. The stronger
requirement on the selected members also restricts the covers the
first player may offer. For compact targets, for instance, each
vertical interval $\{x\}\times[0,1]$ must lie in some member of the
offered cover. That member may depend on $x$.

### A reason to remember one earlier turn

The prescribed pair comes from the
[Fortissimo games](https://topologybyexample.com/journal/00071/). At turn $n=\langle i,j\rangle$
the player may read the covers from turns $i$ and $n$. The pairing
obeys $\langle i,j\rangle\ge i$, and each fixed $i$ can be used again
infinitely often. This repeated access is necessary for both kinds
of simultaneous target on the cylinder. Every winning schedule with
finite replies must make some fixed cover available infinitely often.

Why does the interval leave this schedule intact? For compact targets
there is a direct answer. Keep only choices that swallow a whole
vertical interval over each point of an open set in $L$. The tube
lemma gives enough such sets to play on $L$. For finite targets the
interval is too large to be a target. Instead the player can cover
all subsets of the interval of size at most $n$ with finite choices
on turn $n$. It remains to make sure a horizontal target can be hit
late enough.

### A target missed by every early choice

Fix a finite target $K$ and a turn $n$. From each open set chosen
before $n$ pick one point it misses. This is possible because covers
for finite targets exclude the whole space. Adjoin all these points
to $K$. A winning play covers the enlarged finite set in one chosen
member, which has to occur at or after $n$. The same argument works
with compact targets.

The paper develops this late-coverage argument using the
[upper Vietoris topology](https://topologybyexample.com/journal/00072/), where a target becomes
a point. In this topology taking the two traces of a target on a
disjoint sum gives a pair of targets. Taking products and projections
then relates those pairs to targets on a product. For nonempty spaces
the sum and product give exactly the same winning observation rules
for finite and compact targets, even when the player must take only
one set each turn.
