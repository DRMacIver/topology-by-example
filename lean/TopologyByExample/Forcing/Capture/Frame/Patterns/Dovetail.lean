/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Label

/-!
# Meeting all requirements on a countable support

A condition determines a countable set of requirements. Refining it can
add requirements, but each individual one can be met by a refinement.
We use one countable chain to meet the requirements of a fixed condition
and another to catch every requirement appearing at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {X U p : ZFSet.{u}}

private theorem chain {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hp : p ∈ X) (hR : Definable3 V R)
    (hs : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∃ y ∈ X, P.Le y x ∧ R n x y) :
    ∃ C ∈ ctbl V X, p ∈ C ∧ (∀ x ∈ C, ∀ y ∈ C, P.Le x y ∨ P.Le y x) ∧
      (∀ n ∈ ZFSet.omega, ∃ x ∈ C, ∃ y ∈ C, R n x y) ∧
      ∀ x ∈ C, ∃ n ∈ ZFSet.omega, ∃ y ∈ C, R n x y := by
  obtain ⟨f, hf, h₀, hstep⟩ := exists_omega_chain_of_step hX hp
    (Step := fun n x y ↦ P.Le y x ∧ R n x y) (by zfdef [definable_le P, hR]) hs
  obtain ⟨hfm, hf⟩ := (mem_funsIn omega_mem hX).mp hf
  have hC : ran f ∈ ctbl V X := (mem_ctbl hX).mpr
    ⟨ran_mem hfm, fun x hx ↦ (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hx).choose_spec)).2,
      hasInjectionIn_ran_of_func omega_mem hfm hf⟩
  have hmem (n : ℕ) : apply f (zfNat n) ∈ ran f :=
    mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n)⟩
  have hex {x} (hx : x ∈ ran f) : ∃ n : ℕ, apply f (zfNat n) = x := by
    obtain ⟨m, hm⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hm)).1
    exact ⟨n, apply_eq_of_mem (isFunction_of_isFunc hf) hm⟩
  have hle {i j : ℕ} (hij : i ≤ j) : P.Le (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact P.le_refl _ (hstep i).1.mem_right
    | succ j _ ih => exact (hstep j).1.trans ih
  refine ⟨_, hC, h₀ ▸ hmem 0, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨i, rfl⟩ := hex hx
    obtain ⟨j, rfl⟩ := hex hy
    exact (le_total j i).imp hle hle
  · intro n hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hmem i, _, hmem (i + 1), (hstep i).2⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := hex hx
    exact ⟨_, zfNat_mem_omega i, _, hmem (i + 1), (hstep i).2⟩

/-- A countable family of persistent requirements that can each be met densely
can all be met at once in a countably closed order. -/
theorem meet_countable {S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hc : Closed P X) (hp : p ∈ X) (hpp : P.Le p p)
    (hU : U ∈ V) (hUc : IsCountableIn V U) (hd : Definable2 V S)
    (hmono : ∀ x ∈ X, ∀ y ∈ X, P.Le y x → ∀ u ∈ U, S x u → S y u)
    (hstep : ∀ x ∈ X, P.Le x p → ∀ u ∈ U, ∃ y ∈ X, P.Le y x ∧ S y u) :
    ∃ q ∈ X, P.Le q p ∧ ∀ u ∈ U, S q u := by
  by_cases hu : ∃ u, u ∈ U
  · obtain ⟨u, hu⟩ := hu
    obtain ⟨g, hg, hge⟩ := exists_funsIn_ran_eq_of_isCountableIn hU hU
      (fun _ h ↦ h) hUc hu
    obtain ⟨hgm, hg⟩ := (mem_funsIn omega_mem hU).mp hg
    let A := ZFSet.sep (fun x ↦ P.Le x p) X
    have hpm := trans hX hp
    have hA : A ∈ V := sep_mem_of_definable (by zfdef [definable_le P]) hX
    let R (n _ y : ZFSet.{u}) := ∀ u ∈ U, ZFSet.pair n u ∈ g → S y u
    have hs : ∀ n ∈ ZFSet.omega, ∀ x ∈ A, ∃ y ∈ A, P.Le y x ∧ R n x y := by
      intro n hn x hx
      obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨u, hu, hun⟩ := hg.2 n hn
      obtain ⟨y, hy, hyx, hyu⟩ := hstep x hx hx' _ (ZFSet.pair_mem_prod.mp (hg.1 hu)).2
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hy, hyx.trans hx'⟩, hyx, fun z _ hz ↦ (hun z hz).symm ▸ hyu⟩
    obtain ⟨C, hC, hpC, hlin, hall, -⟩ := chain hA (ZFSet.mem_sep.mpr ⟨hp, hpp⟩)
      (R := R) (by unfold R; zfdef [hd]) hs
    obtain ⟨hm, hs, hcc⟩ := (mem_ctbl hA).mp hC
    have hsub : C ⊆ X := fun _ h ↦ ZFSet.sep_subset (hs h)
    obtain ⟨q, hq, hlo⟩ := hc C ((mem_ctbl hX).mpr ⟨hm, hsub, hcc⟩) hlin
    refine ⟨q, hq, hlo p hpC, fun v hv ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_ran.mp (hge.symm ▸ hv : v ∈ ran g)
    obtain ⟨_, -, y, hy, h⟩ := hall n (ZFSet.pair_mem_prod.mp (hg.1 hn)).1
    exact hmono _ (hsub hy) _ hq (hlo y hy) v hv (h v hv hn)
  · exact ⟨p, hp, hpp, fun u h ↦ (hu ⟨u, h⟩).elim⟩

/-- Simultaneously meet all requirements on the final support. The support
of a lower bound of a nonempty countable chain can be chosen to introduce
no new requirements. -/
theorem dovetail {K S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ V) (hsub : X ⊆ P.P) (hU : U ∈ V) (hp : p ∈ X)
    (hc : Closed P X) (hK : Definable2 V K) (hd : Definable2 V S)
    (hcount : ∀ x ∈ X, IsCountableIn V (ZFSet.sep (K x) U))
    (hmono : ∀ x ∈ X, ∀ y ∈ X, P.Le y x → ∀ u ∈ U, S x u → S y u)
    (hdense : ∀ x ∈ X, ∀ y ∈ X, P.Le y x → ∀ u ∈ U, K x u →
      ∃ z ∈ X, P.Le z y ∧ S z u)
    (hcont : ∀ C ∈ ctbl V X, (∃ x, x ∈ C) → (∀ x ∈ C, ∀ y ∈ C, P.Le x y ∨ P.Le y x) →
      ∃ q ∈ X, (∀ x ∈ C, P.Le q x) ∧ ∀ u ∈ U, K q u → ∃ x ∈ C, K x u) :
    ∃ q ∈ X, P.Le q p ∧ ∀ u ∈ U, K q u → S q u := by
  let R (_ x y : ZFSet.{u}) := ∀ u ∈ U, K x u → S y u
  have hs : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∃ y ∈ X, P.Le y x ∧ R n x y := by
    intro n _ x hx
    have hxm := trans hX hx
    have he : ZFSet.sep (K x) U ∈ V := sep_mem_of_definable (by zfdef [hK]) hU
    obtain ⟨y, hy, hyx, h⟩ := meet_countable hX hc hx (P.le_refl x (hsub hx)) he
      (hcount x hx) hd
      (fun a ha b hb hl u hu ↦ hmono a ha b hb hl u (ZFSet.mem_sep.mp hu).1)
      (fun a ha hl u hu ↦ hdense x hx a ha hl u (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp hu).2)
    exact ⟨y, hy, hyx, fun u hu h' ↦ h _ (ZFSet.mem_sep.mpr ⟨hu, h'⟩)⟩
  obtain ⟨C, hC, hpC, hlin, -, hall⟩ := chain hX hp
    (R := R) (by unfold R; zfdef [hK, hd]) hs
  obtain ⟨q, hq, hl, hlim⟩ := hcont C hC ⟨p, hpC⟩ hlin
  refine ⟨q, hq, hl _ hpC, fun u hu hku ↦ ?_⟩
  obtain ⟨x, hx, hxu⟩ := hlim u hu hku
  obtain ⟨_, -, y, hy, h⟩ := hall x hx
  exact hmono y (((mem_ctbl hX).mp hC).2.1 hy) q hq (hl y hy) u hu (h u hu hxu)

end TopologyByExample.Forcing.CapturePatterns
