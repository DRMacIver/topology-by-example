---
property: markov-menger
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.CountableDeletion.not_markovMenger
---
A Markov Menger strategy would cover $X'$ by countably many relatively
compact sets. Indeed, for each turn take the points covered by the
strategy's response to every open cover on that turn. A point missed by
all these sets could be avoided throughout the play by choosing the
covers turn by turn.

Each relatively compact set must be finite. Otherwise it contains a
countably infinite $D$. The open cover consisting of
$X'\setminus(D\setminus\{d\})$ for $d\in D$ has no finite subfamily covering
$D$, since each member meets $D$ only at $d$. Openness follows because
[countable sets are closed](countable-sets-closed.md). A countable union
of finite sets cannot exhaust $X'$. $\blacksquare$
