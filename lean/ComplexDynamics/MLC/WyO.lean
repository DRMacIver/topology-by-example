/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.WyN
public import MLC.Wr5C

public section

/-!
# The Wave Lemma, part O: the map of the strips

`etEx`: `EtEx` holds (`Wr5.exists_et`).

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.Wy

theorem etEx : EtEx := fun _ _ _ _ _ _ _ _ _ B C h =>
  Wr5.exists_et B.cpt h (by obtain ⟨O, -, o2, o3, -⟩ := B.near; exact o2.trans o3) C.cpt B.ac C.ac B.fib C.fib

end MLC.Wy
