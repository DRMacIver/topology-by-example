/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Counting pointed components of an Alexandrov space

Number the points of each countable connected component and record the
specialisation relation on the numbers. Equal records allow us to exchange
two clopen components by matching the numbers. A bound on the multiplicity
of each pointed record follows from the action of the homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A subset on which every transposition extends to an autohomeomorphism is
countable if the homeomorphism group is abelian or countable. -/
theorem countable_of_transpositions
    (hg : AbelianHomeomorphismGroup X ∨ CountableHomeomorphismGroup X) {S : Set X}
    (hs : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∃ e : X ≃ₜ X, e x = y ∧ e y = x ∧
      ∀ z ∈ S, z ≠ x → z ≠ y → e z = z) : S.Countable := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact countable_empty
  rcases hg with h | h
  · have hd : (S \ {x}).Subsingleton := by
      rintro y ⟨hy, hyx⟩ z ⟨hz, hzx⟩
      change y ≠ x at hyx
      change z ≠ x at hzx
      by_contra hyz
      obtain ⟨f, hf, _, hf'⟩ := hs x hx y hy hyx.symm
      obtain ⟨g, hg, _, hg'⟩ := hs x hx z hz hzx.symm
      have he : g (f x) = f (g x) := congrArg (fun e : X ≃ₜ X ↦ e x) (h.out f g)
      rw [hf, hg, hg' y hy hyx hyz, hf' z hz hzx (Ne.symm hyz)] at he
      exact hyz he
    refine ((countable_singleton x).union hd.countable).mono fun y hy ↦ ?_
    exact or_iff_not_imp_left.mpr fun hne ↦ ⟨hy, hne⟩
  have := h.out
  refine (countable_range fun f : X ≃ₜ X ↦ f x).mono fun y hy ↦ ?_
  rcases eq_or_ne x y with rfl | hne
  · exact ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨f, hf, _⟩ := hs x hx y hy hne
  exact ⟨f, hf⟩

private def labelledRelation (r : X → ℕ) (S : Set X) : Set (ℕ × ℕ) :=
  {p | ∃ x ∈ S, ∃ y ∈ S, r x = p.1 ∧ r y = p.2 ∧ x ⤳ y}

variable {r : X → ℕ} {S T : Set X}

private theorem mem_labelledRelation (hi : InjOn r S) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    (r x, r y) ∈ labelledRelation r S ↔ x ⤳ y := by
  refine ⟨?_, fun h ↦ ⟨x, hx, y, hy, rfl, rfl, h⟩⟩
  rintro ⟨a, ha, b, hb, hax, hby, hab⟩
  exact hi ha hx hax ▸ hi hb hy hby ▸ hab

private theorem exists_same_label (he : labelledRelation r S = labelledRelation r T) :
    ∀ x ∈ S, ∃ y ∈ T, r y = r x := by
  intro x hx
  have h : (r x, r x) ∈ labelledRelation r S := ⟨x, hx, x, hx, rfl, rfl, specializes_rfl⟩
  rw [he] at h
  obtain ⟨y, hy, _, _, heq, _⟩ := h
  exact ⟨y, hy, heq⟩

variable [AlexandrovDiscrete X]

private theorem swap_clopen (hs : IsClopen S) (ht : IsClopen T) (hd : Disjoint S T)
    (hi : InjOn r S) (hj : InjOn r T) (he : labelledRelation r S = labelledRelation r T) :
    ∃ e : X ≃ₜ X, (∀ a ∈ S, ∀ b ∈ T, r a = r b → e a = b ∧ e b = a) ∧
      ∀ z ∉ S, z ∉ T → e z = z := by
  classical
  choose! f hf hf' using exists_same_label he
  choose! g hg hg' using exists_same_label he.symm
  let σ (x : X) := if x ∈ S then f x else if x ∈ T then g x else x
  have hS (x : X) (hx : x ∈ S) : σ x ∈ T ∧ r (σ x) = r x := by
    rw [show σ x = f x from ite_eq_left hx]
    exact ⟨hf x hx, hf' x hx⟩
  have hT (x : X) (hx : x ∈ T) : σ x ∈ S ∧ r (σ x) = r x := by
    rw [show σ x = g x by simp [σ, hx, disjoint_right.mp hd hx]]
    exact ⟨hg x hx, hg' x hx⟩
  have hfix (x : X) (hx : x ∉ S) (hx' : x ∉ T) : σ x = x := by simp [σ, hx, hx']
  have hswap (a : X) (ha : a ∈ S) (b : X) (hb : b ∈ T) (hab : r a = r b) :
      σ a = b ∧ σ b = a :=
    ⟨hj (hS a ha).1 hb ((hS a ha).2.trans hab), hi (hT b hb).1 ha ((hT b hb).2.trans hab.symm)⟩
  have hσ : Involutive σ := by
    intro x
    by_cases hx : x ∈ S
    · exact (hswap x hx _ (hS x hx).1 (hS x hx).2.symm).2
    by_cases hx' : x ∈ T
    · exact (hswap _ (hT x hx').1 x hx' (hT x hx').2).1
    rw [hfix x hx hx', hfix x hx hx']
  have hmap (x y : X) (hxy : x ⤳ y) : σ x ⤳ σ y := by
    by_cases hx : x ∈ S
    · have hy := hxy.mem_closed hs.isClosed hx
      apply (mem_labelledRelation hj (hS x hx).1 (hS y hy).1).mp
      rw [(hS x hx).2, (hS y hy).2, ← he]
      exact (mem_labelledRelation hi hx hy).mpr hxy
    by_cases hx' : x ∈ T
    · have hy := hxy.mem_closed ht.isClosed hx'
      apply (mem_labelledRelation hi (hT x hx').1 (hT y hy).1).mp
      rw [(hT x hx').2, (hT y hy).2, he]
      exact (mem_labelledRelation hj hx' hy).mpr hxy
    rw [hfix x hx hx', hfix y (mt (hxy.mem_open hs.isOpen) hx) (mt (hxy.mem_open ht.isOpen) hx')]
    exact hxy
  have hc : Continuous σ := continuous_def.mpr fun _ ho ↦
    isOpen_iff_forall_specializes.mpr fun x y hxy ↦ (hmap x y hxy).mem_open ho
  exact ⟨⟨hσ.toPerm σ, hc, hc⟩, hswap, hfix⟩

/-- Countable connected components in an Alexandrov space admit only continuum
many pointed specialisation relations. The group assumption bounds each fibre. -/
theorem cardinality_of_countable_components
    (hg : AbelianHomeomorphismGroup X ∨ CountableHomeomorphismGroup X)
    (hc : ∀ x : X, (connectedComponent x).Countable) : #X ≤ 𝔠 := by
  choose! f hf using fun C : Set X ↦ fun h : C.Countable ↦ countable_iff_exists_injOn.mp h
  let n (x : X) := f (connectedComponent x) x
  have hi (x : X) : InjOn n (connectedComponent x) := by
    intro y hy z hz he
    unfold n at he
    rw [← connectedComponent_eq hy, ← connectedComponent_eq hz] at he
    exact hf _ (hc x) hy hz he
  let code (x : X) := (labelledRelation n (connectedComponent x), n x)
  have hsep {x y : X} (he : code x = code y) (hne : x ≠ y) : x ∉ connectedComponent y :=
    fun h ↦ hne (hi y h mem_connectedComponent (congrArg Prod.snd he))
  have hsmall (c : Set (ℕ × ℕ) × ℕ) : (code ⁻¹' {c}).Countable := by
    apply countable_of_transpositions hg
    intro x hx y hy hne
    have he : code x = code y := (show code x = c from hx).trans (show code y = c from hy).symm
    have hd := connectedComponent_disjoint (mt connectedComponent_eq_iff_mem.mp (hsep he hne))
    obtain ⟨e, hswap, hfix⟩ := swap_clopen isClopen_connectedComponent isClopen_connectedComponent
      hd (hi x) (hi y) (congrArg Prod.fst he)
    obtain ⟨hxy, hyx⟩ :=
      hswap x mem_connectedComponent y mem_connectedComponent (congrArg Prod.snd he)
    refine ⟨e, hxy, hyx, fun z hz hzx hzy ↦ ?_⟩
    have he' : code z = code x := (show code z = c from hz).trans (show code x = c from hx).symm
    exact hfix z (hsep he' hzx) (hsep (he'.trans he) hzy)
  have hle := lift_mk_le_lift_mk_mul_of_lift_mk_preimage_le (c := ℵ₀) code fun c ↦ by
    rw [lift_uzero]
    exact le_aleph0_iff_set_countable.mpr (hsmall c)
  simpa only [lift_uzero, mk_prod, mk_set, mk_nat, mul_eq_self le_rfl, two_power_aleph0,
    continuum_mul_aleph0, lift_continuum] using hle

end TopologyByExample.HomeoGroups
