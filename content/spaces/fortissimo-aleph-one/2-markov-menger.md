---
value: true
status: lean
lean: TopologyByExample.Fortissimo.twoMarkov
---
For each $\alpha<\omega_1$ fix a finite-to-one function $f_\alpha:\alpha\to\mathbb N$ so that any two functions agree except at finitely many points of their common domain. Such a family can be constructed recursively. At successors extend by one value. At a countable limit take an increasing sequence of ordinals cofinal in it, starting at zero. On the $j$th successive interval use the function indexed by its upper endpoint, raising any values below $j$ to $j$. This changes only finitely many values there, and each earlier domain meets only finitely many intervals. Each value occurs in only finitely many intervals and finitely often in each.

For each cover choose a member containing the special point and an ordinal bounding its countable complement strictly. In inning $n$ take this member and, writing $\alpha$ for the bound, cover every $\xi<\alpha$ with $f_\alpha(\xi)\le n$. Also cover the points where the functions for the current and preceding bounds disagree on their common domain. Omit this last step in the first inning. These finite choices can be fixed in advance for each pair of covers and inning number.

A point missed throughout would lie below every bound. Its function value would never change, so the inning numbered by that value would cover it. $\blacksquare$
