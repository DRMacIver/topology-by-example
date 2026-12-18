---
name: Two-cover memory under stronger game hypotheses
origin: here
status: open
literature_search: 'The paper of Clontz and Dow asks the unrestricted question. A search for 2-Markov Menger strategies and the one-point Lindelöfification did not yield a resolution of these variants.'
properties: [strategically-rothberger, strategically-k-menger, strategically-k-rothberger, 2-markov-menger]
combinations:
  - [strategically-rothberger, ~2-markov-menger]
  - [strategically-k-menger, ~2-markov-menger]
  - [strategically-k-rothberger, ~2-markov-menger]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Can a space fail to be [2-Markov Menger](../properties/2-markov-menger.md)
if the second player has a winning strategy in the Rothberger game?
What if the hypothesis is instead a winning strategy in the $k$-Menger
game, or in the $k$-Rothberger game?

## Discussion

A positive answer to any of the three questions would also give a
positive answer to the [ordinary Menger question](two-markov-menger.md).
A winning [Rothberger strategy](../theorems/strategically-rothberger-implies-strategically-menger.md)
or [compact-cover Menger strategy](../theorems/strategically-k-menger-implies-strategically-menger.md)
suffices to win the ordinary Menger game. A winning $k$-Rothberger strategy
[also wins the $k$-Menger game](../theorems/strategically-k-rothberger-implies-strategically-k-menger.md).
