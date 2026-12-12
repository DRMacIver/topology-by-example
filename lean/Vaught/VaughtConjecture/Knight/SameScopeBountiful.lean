/-
Copyright (c) 2026 Cameron Freer. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.FullScopeBountiful

/-! # Same-scope grade extension: compatibility import

The general theorem `bountiful_same_scope` now lives with its full-scope
specialization in `FullScopeBountiful`. Both are derived from the common
bounded-tail splice; this path preserves all previous imports.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section
