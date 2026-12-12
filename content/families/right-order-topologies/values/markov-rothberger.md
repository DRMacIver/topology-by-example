---
property: markov-rothberger
value: true
when: [nonempty, countable-coinitial]
status: lean
lean: TopologyByExample.CoverGames.upper
---
List a countable coinitial set as $x_0,x_1,\ldots$, allowing repetitions.
At turn $n$ choose a member containing $x_n$. It contains every point
above $x_n$ because open sets are upper sets. $\blacksquare$
