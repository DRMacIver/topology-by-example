/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.NyA
public import MLC.NcZB

public section

/-!
# (AL) for all bases

`firstOut` (`MLC/NyA.lean`) is the hypothesis `FirstEx` of `al_of_first` (`MLC/NcZB.lean`).

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC.Nc

/-- **`Wd.AL`** -/
theorem al : Wd.AL := al_of_first fun _p _q _ _ _c _r _K _a _θ _Z _I _U _C _L _fs _is _Θs _h _P _D _E _A W _b _q₁ _t₀ _N _G _l HL S V H => firstOut W S HL V H

end MLC.Nc
