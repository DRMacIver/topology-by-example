/-
Copyright (c) 2026 Cameron Freer. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.BlockStages
public import VaughtConjecture.Knight.Rank

/-! # Block geometry: compatibility import

The elementary schedule and comparison lemmas live in `BlockStages`. This old
entry point also reexports `Rank`, preserving its historical import interface.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section
