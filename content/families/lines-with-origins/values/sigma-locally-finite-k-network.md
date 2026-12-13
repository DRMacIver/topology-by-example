---
property: sigma-locally-finite-k-network
value: true
when: [uncountable]
status: lean
lean: TopologyByExample.LineWithOrigins.sigmaLocallyFiniteKNetwork
---
Take all rational-endpoint open intervals with zero removed, viewed in the common punctured line, and all singletons $\{0_i\}$. Each point has a neighbourhood containing at most one origin, so those singletons form a locally finite family. The remaining members are countable in number. For a compact set $K$ inside an open set $U$, each point of $K$ has a neighbourhood inside $U$ given by such a punctured interval, with the point itself added if it is an origin. Finitely many of these neighbourhoods cover $K$, giving the required finite family. $\blacksquare$
