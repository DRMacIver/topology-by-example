/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreDetector
public import TopologyByExample.Theorems.MaltsevCompact.K.QuaternionTwist
public import TopologyByExample.Theorems.MaltsevCompact.K.Reachability

/-!
# The quaternion obstruction for products of scalar images

An equivariant map with nontrivial scalar character on the quaternion
sphere would impose the two-row identity on the Moore-space classes on
a tower. The relative injectivity of the tower rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [CommGroup G] [Finite G]

theorem no_sphere {Y : Base G} {f : Base.Map Y (Moore.pt G)}
    (hf : (Moore.test G).Preserves f) {χ : G →* Circle} (hn : χ ≠ 1)
    {q : Y → Q} (hq : Continuous q) (he : ∀ g y, q (Y.act g y) = scalar (χ g) * q y) :
    False := by
  obtain ⟨a, ha⟩ := Moore.detects_after hn hf
  exact ha (sphere_relation (q := fun y : Y.prod (Moore.base G) ↦ q y.1)
    (hq.comp continuous_fst) (χ := χ) (fun g y ↦ he g y.1) a)

variable {H : Type} [TopologicalSpace H] [Group H] {c : H} {u : Circle}

theorem Reaches.no_sphere {m : ℕ} [NeZero m] (h : Reaches (Cyc.gen m) c)
    (hu : u ^ m = 1) (hn : u ≠ 1) {F : H → Q} (hf : Continuous F)
    (he : ∀ x, F (c * x) = scalar u * F x) : False := by
  obtain ⟨χ, hχ⟩ := Cyc.character hu
  have hχ' : χ ≠ 1 := fun e ↦ hn (hχ.symm.trans (DFunLike.congr_fun e _))
  obtain ⟨Y, f, hY, p, hp, ep⟩ := h.2 (Moore.test _) (Moore.pt _)
  refine K.no_sphere hY hχ' (hf.comp hp) ?_
  intro g y
  obtain ⟨n,rfl⟩ := Cyc.generates g
  induction n with
  | zero => rw [pow_zero,Y.unit,map_one,map_one,one_mul]
  | succ n ih =>
    rw [pow_succ',Y.mul,comp_apply,ep,he,map_mul,hχ,map_mul,mul_assoc,← ih]
    rfl

theorem quaternion_obstruction [IsTopologicalGroup H] (hc : c ∈ reachable H)
    (hu : u ^ 7 = 1) (hn : u ≠ 1) {F : H → Q} (hf : Continuous F)
    (he : ∀ x, F (c * x) = scalar u * F x) : False := by
  have h : ∀ᶠ r : ℕ in atTop, Reaches (Cyc.gen (7 ^ r)) c := hc
  obtain ⟨r,hr,hr'⟩ := (h.and (eventually_ge_atTop 1)).exists
  refine hr.no_sphere ?_ hn hf he
  obtain ⟨m,hm⟩ := pow_dvd_pow 7 hr'
  rw [hm,pow_one,pow_mul,hu,one_pow]

end TopologyByExample.MaltsevCompact.K
