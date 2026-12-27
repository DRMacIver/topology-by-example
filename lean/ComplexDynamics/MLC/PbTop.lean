/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TnBC
public import MLC.TnCB
public import MLC.TnFI
public import MLC.TnEJ
public import MLC.TnLB
public import MLC.PbFB

public section

/-! # The top theorem with the tuning theorem proved

`Tun.PullBack` is proved (`Pb.pullBack`), so the tuning theorem of Douady and Hubbard, `Tun.DHT`, is proved without hypotheses: `Tn.dht`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
open MLC.HC MLC.Tun

/-- **The tuning theorem** ([DH85], [Dou86]): every small copy of `M` is the image of `M` under an injective continuous map that keeps the class of the straightening. -/
theorem Tn.dht : DHT := Tn.dht_pull Pb.pullBack

end MLC
