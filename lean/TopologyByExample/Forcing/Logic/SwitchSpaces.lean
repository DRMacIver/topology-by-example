/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSequences
public import TopologyByExample.Forcing.Logic.PermutationSeparation
public import TopologyByExample.Forcing.Logic.SwitchCardinals

/-!
# Nine principles under a change of membership

Most of these statements only need the switch to leave arithmetic
alone. The disjoint expansion statement also mentions ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

open Topology

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {s}
  {x y a b X Y A B D w U V τ σ f g : M.Domain}

namespace Arithmetic

variable (h : s.Arithmetic w)

include h

theorem t_iff : T s.model ↔ T M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.small h) (p.seqCompact h))))

theorem a_iff : Topology.A s.model ↔ Topology.A M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.countablyTight h) (p.sequential h))))

theorem v_iff : Topology.V s.model ↔ Topology.V M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.separable h) (imp_congr (p.seqCompact h) (p.small h)))))

theorem l_iff : L s.model ↔ L M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.perfectlyNormal h) (p.separable h))))

theorem n_iff : N s.model ↔ N M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.perfectlyNormal h)
    (imp_congr (p.countablyCompact h) (p.compact h)))

theorem k_iff : K s.model ↔ K M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.hereditarilySeparable h) (p.perfectlyNormal h))))

theorem b_iff : Topology.B s.model ↔ Topology.B M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr p.completelyNormal (p.seqCompact h))))

theorem j_iff : J s.model ↔ J M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr (p.separable h) (imp_congr p.completelyNormal (p.countablyTight h)))))

end Arithmetic

theorem Nonregular.f_iff (h : s.Nonregular w) : F s.model ↔ F M :=
  let p := Perm.ident M
  h.arithmetic.exists_naturals (h.ex_hartogs fun _ hk => p.spaces fun _ _ =>
    imp_congr p.normal (imp_congr p.t1 (imp_congr (p.firstCountable h.arithmetic)
      (p.all_sub fun _ _ => imp_congr p.closed (imp_congr p.discreteIn
        (imp_congr (p.bounded_fixed (h.old_fixed hk.1)) p.disjointExpansion))))))

end Switch

end TopologyByExample.Forcing.MembershipModel
