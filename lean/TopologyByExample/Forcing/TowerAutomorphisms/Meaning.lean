/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Forcing.TowerAutomorphisms.Formula
public import TopologyByExample.Forcing.TowerAutomorphisms.Normal

/-!
# The meaning of the formula for the order of a tower forcing

In a transitive model which contains the filter, the coding and the set of normal conditions, the
formula for the order of a stage defines this order. The interpretation uses the normal
conditions to read off the earlier permutations, allowing the same proof for pure towers
and for towers interleaved with other iterands.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

/-- To read off permutations we need the code and a notion of normal condition. -/
structure Presentation extends Code.{u} where
  /-- Conditions whose coordinates can be read directly as codes for permutation stems. -/
  normal : ZFSet.{u} → Prop

namespace Presentation

/-- Read the permutation of level `ζ` from the normal conditions in `K`. -/
@[expose] def tow (D : Presentation.{u}) (K : Set ZFSet.{u}) (ζ : ZFSet.{u}) (i j : ℕ) : Prop :=
  ∃ p ∈ K, D.normal p ∧ ζ ∈ dom p ∧ D.st ζ (apply p ζ) i j

/-- The permutation keeps the promises in `L` from `k` onwards. -/
@[expose] def Keeps (D : Presentation.{u}) (K : Set ZFSet.{u}) (α L : ZFSet.{u}) (k : ℕ) : Prop :=
  Cut (D.tow K α) k ∧ ∀ ζ ν, ZFSet.pair ζ ν ∈ L → Follows k (D.tow K α) (D.tow K ζ) (ev K ν)

/-- Coherence may be witnessed by any earlier tower stage in `I`. -/
@[expose] def Act (D : Presentation.{u}) (K : Set ZFSet.{u}) (I β a : ZFSet.{u}) : Prop :=
  ∃ k, IsStem k (D.st β a) ∧ (D.pr β a = ∅ ∨ ∃ α ∈ I, D.Keeps K α (D.pr β a) k)

/-- The order read from the code, on the designated earlier tower stages. -/
@[expose] def Rel (D : Presentation.{u}) (K : Set ZFSet.{u}) (I β a b : ZFSet.{u}) : Prop :=
  D.Act K I β b →
    (∃ k, IsStem k (D.st β b) ∧ (∀ i j, D.st β b i j → D.st β a i j) ∧ D.pr β b ⊆ D.pr β a ∧
      ∀ ζ ν, ZFSet.pair ζ ν ∈ D.pr β b → Follows k (D.st β a) (D.tow K ζ) (ev K ν)) ∧
    (D.Act K I β a ∨ (∀ i j, ¬ D.st β b i j) ∧ D.pr β b = ∅)

variable {T : Set ZFSet.{u}} [TransitiveModel T] {D : Presentation.{u}} {K : Set ZFSet.{u}}
  {G Q I β a b ζ ν L : ZFSet.{u}} {i j k : ℕ} {f : ZFSet.{u} → ZFSet.{u} → Prop}
  {g : ℕ → ℕ → Prop}

/-- The model `T` contains the filter `G` with the members of `K` and the set `Q` of normal
conditions. -/
structure Holds (T : Set ZFSet.{u}) (D : Presentation.{u}) (K : Set ZFSet.{u}) (G Q : ZFSet.{u}) :
    Prop where
  filter : ∀ x, x ∈ G ↔ x ∈ K
  func : ∀ p ∈ K, IsFunction p
  sub : K ⊆ T
  normal : ∀ p ∈ K, p ∈ Q ↔ D.normal p
  X_mem : D.X ∈ T
  E_sub : ∀ β a x, ZFSet.pair β (ZFSet.pair a x) ∈ D.E → x ∈ ZFSet.sUnion D.X

theorem stF_iff : StF T D.S β a (zfNat i) (zfNat j) ↔ D.st β a i j :=
  ⟨fun ⟨_, _, h, h'⟩ ↦ by subst h; exact h', fun h ↦
    ⟨_, pair_mem (zfNat_mem i) (zfNat_mem j), rfl, h⟩⟩

theorem prF_iff (h : Holds T D K G Q) (hζ : ζ ∈ T) (hν : ν ∈ T) :
    PrF T D.E β a ζ ν ↔ ZFSet.pair ζ ν ∈ D.pr β a :=
  ⟨fun ⟨_, _, h1, h2⟩ ↦ ZFSet.mem_sep.mpr (h1 ▸ ⟨h.E_sub _ _ _ h2, h2⟩),
    fun h ↦ ⟨_, pair_mem hζ hν, rfl, (ZFSet.mem_sep.mp h).2⟩⟩

theorem mem_of_pr (h : Holds T D K G Q) (hx : ZFSet.pair ζ ν ∈ D.pr β a) : ζ ∈ T ∧ ν ∈ T :=
  IsTransitiveClass.of_pair_mem trans (trans (sUnion_mem h.X_mem) (ZFSet.mem_sep.mp hx).1)

theorem towF_iff (h : Holds T D K G Q) :
    TowF T G Q D.S ζ (zfNat i) (zfNat j) ↔ tow D K ζ i j := by
  constructor
  · rintro ⟨p, hp, hpQ, a, -, hpa, hs⟩
    have hp := (h.filter p).mp hp
    refine ⟨p, hp, (h.normal p hp).mp hpQ, mem_dom.mpr ⟨a, hpa⟩, ?_⟩
    rw [apply_eq_of_mem (h.func p hp) hpa]
    exact stF_iff.mp hs
  · rintro ⟨p, hp, hn, hd, hs⟩
    have hpa := pair_apply_mem (h.func p hp) hd
    exact ⟨p, (h.filter p).mpr hp, (h.normal p hp).mpr hn, _,
      (IsTransitiveClass.of_pair_mem trans (trans (h.sub hp) hpa)).2, hpa, stF_iff.mpr hs⟩

omit [TransitiveModel T] in
theorem cutF_iff (hf : ∀ i j, f (zfNat i) (zfNat j) ↔ g i j) : CutF f (zfNat k) ↔ Cut g k := by
  constructor
  · intro h i hi
    obtain ⟨x, hx, h'⟩ := h _ (zfNat_mem_iff.mpr hi)
    obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hx
    exact ⟨j, hj, (hf i j).mp h'⟩
  · intro h x hx
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hx
    obtain ⟨j, hj, h'⟩ := h i hi
    exact ⟨_, zfNat_mem_iff.mpr hj, (hf i j).mpr h'⟩

omit [TransitiveModel T] in
theorem evF_iff (h : Holds T D K G Q) : (∃ t ∈ G, ZFSet.pair (zfNat i) t ∈ ν) ↔ i ∈ ev K ν :=
  exists_congr fun t ↦ and_congr_left fun _ ↦ h.filter t

theorem followsF_iff (h : Holds T D K G Q) (hf : ∀ i j, f (zfNat i) (zfNat j) ↔ g i j) :
    FollowsF T G Q D.S ZFSet.omega f (zfNat k) ζ ν ↔ Follows k g (tow D K ζ) (ev K ν) := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun m hm hc ↦ ?_, fun i hi x j hx hj ↦ ?_⟩
    · exact (cutF_iff fun _ _ ↦ towF_iff h).mp (h1 _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm)
        ((cutF_iff hf).mpr hc))
    · have h3 := h2 _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr hi) _ (zfNat_mem_omega x) _
        (zfNat_mem_omega j) ((hf i x).mpr hx) ((towF_iff h).mpr hj)
      rw [evF_iff h, evF_iff h] at h3
      exact ⟨h3.1, h3.2⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun m hm hkm hc ↦ ?_, fun i hi hki x hx j hj hix hjx ↦ ?_⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact (cutF_iff fun _ _ ↦ towF_iff h).mpr
        (h1 m (zfNat_subset_iff.mp hkm) ((cutF_iff hf).mp hc))
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      rw [evF_iff h, evF_iff h]
      have h3 := h2 i (zfNat_subset_iff.mp hki) x j ((hf i x).mp hix) ((towF_iff h).mp hjx)
      exact ⟨h3.mp, h3.mpr⟩

omit [TransitiveModel T] in
theorem stemF_iff (hf : ∀ i j, f (zfNat i) (zfNat j) ↔ g i j) :
    StemF ZFSet.omega f (zfNat k) ↔ IsStem k g := by
  have hω := zfNat_mem_omega.{u}
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨⟨fun {i j j'} h h' ↦ ?_, fun {i i' j} h h' ↦ ?_⟩, fun {i j} h ↦ ?_,
      (cutF_iff hf).mp h2⟩
    · exact zfNat_injective (h3 _ (hω i) _ (hω j) _ (hω j') ((hf _ _).mpr h) ((hf _ _).mpr h'))
    · exact zfNat_injective (h4 _ (hω i) _ (hω i') _ (hω j) ((hf _ _).mpr h) ((hf _ _).mpr h'))
    · exact (h1 _ (hω i) _ (hω j) ((hf _ _).mpr h)).imp zfNat_mem_iff.mp zfNat_mem_iff.mp
  · intro h
    refine ⟨fun i hi j hj h' ↦ ?_, (cutF_iff hf).mpr h.cut, fun i hi j hj j' hj' h1 h2 ↦ ?_,
      fun i hi i' hi' j hj h1 h2 ↦ ?_⟩ <;> obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi <;>
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    · have := h.lt ((hf _ _).mp h')
      exact ⟨zfNat_mem_iff.mpr this.1, zfNat_mem_iff.mpr this.2⟩
    · obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
      rw [h.func ((hf _ _).mp h1) ((hf _ _).mp h2)]
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi'
      rw [h.inj ((hf _ _).mp h1) ((hf _ _).mp h2)]

/-- The formula for keeping the promises in `L` has the intended meaning. -/
theorem keepsF_iff (h : Holds T D K G Q) (hL : L ∈ T) :
    (CutF (TowF T G Q D.S β) (zfNat k) ∧ ∀ ζ ∈ T, ∀ ν ∈ T, ZFSet.pair ζ ν ∈ L →
      FollowsF T G Q D.S ZFSet.omega (TowF T G Q D.S β) (zfNat k) ζ ν) ↔ Keeps D K β L k := by
  refine and_congr (cutF_iff fun _ _ ↦ towF_iff h) ⟨fun h' ζ ν hx ↦ ?_, fun h' ζ _ ν _ hx ↦ ?_⟩
  · have := IsTransitiveClass.of_pair_mem trans (trans hL hx)
    exact (followsF_iff h fun _ _ ↦ towF_iff h).mp (h' ζ this.1 ν this.2 hx)
  · exact (followsF_iff h fun _ _ ↦ towF_iff h).mpr (h' ζ ν hx)

private theorem empty_iff (h : Holds T D K G Q)
    (hp : ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν) :
    (∀ ζ ∈ T, ∀ ν ∈ T, ¬ PrF T D.E β a ζ ν) ↔ D.pr β a = ∅ := by
  constructor
  · intro h'
    refine (ZFSet.eq_empty _).mpr fun x hx ↦ ?_
    obtain ⟨ζ, ν, rfl⟩ := hp x hx
    have := mem_of_pr h hx
    exact h' ζ this.1 ν this.2 ((prF_iff h this.1 this.2).mpr hx)
  · intro h' ζ hζ ν hν hx
    exact ZFSet.notMem_empty _ (h' ▸ (prF_iff h hζ hν).mp hx)

private theorem actF_iff (h : Holds T D K G Q)
    (hp : ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν) :
    ActF T G Q D.S D.E ZFSet.omega I β a ↔ Act D K I β a := by
  have hk (α : ZFSet.{u}) (k : ℕ) : (CutF (TowF T G Q D.S α) (zfNat k) ∧ ∀ ζ ∈ T, ∀ ν ∈ T,
      PrF T D.E β a ζ ν → FollowsF T G Q D.S ZFSet.omega (TowF T G Q D.S α) (zfNat k) ζ ν) ↔
        Keeps D K α (D.pr β a) k := by
    refine and_congr (cutF_iff fun _ _ ↦ towF_iff h) ⟨fun h' ζ ν hx ↦ ?_, fun h' ζ hζ ν hν hx ↦ ?_⟩
    · have := mem_of_pr h hx
      exact (followsF_iff h fun _ _ ↦ towF_iff h).mp
        (h' ζ this.1 ν this.2 ((prF_iff h this.1 this.2).mpr hx))
    · exact (followsF_iff h fun _ _ ↦ towF_iff h).mpr (h' ζ ν ((prF_iff h hζ hν).mp hx))
  constructor
  · rintro ⟨n, hn, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (stemF_iff fun _ _ ↦ stF_iff).mp h1, h2.imp (empty_iff h hp).mp
      fun ⟨α, hα, h3⟩ ↦ ⟨α, hα, (hk α n).mp h3⟩⟩
  · rintro ⟨n, h1, h2⟩
    exact ⟨_, zfNat_mem_omega n, (stemF_iff fun _ _ ↦ stF_iff).mpr h1, h2.imp (empty_iff h hp).mpr
      fun ⟨α, hα, h3⟩ ↦ ⟨α, hα, (hk α n).mpr h3⟩⟩

/-- The formula for the order of a stage has the intended meaning. -/
theorem relF_iff (h : Holds T D K G Q)
    (ha : ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν)
    (hb : ∀ x ∈ D.pr β b, ∃ ζ ν, x = ZFSet.pair ζ ν) :
    RelF T G Q D.S D.E ZFSet.omega I β a b ↔ Rel D K I β a b := by
  refine imp_congr (actF_iff h hb) (and_congr ⟨?_, ?_⟩ (or_congr (actF_iff h ha)
    (and_congr ⟨fun h' i j hs ↦ ?_, fun h' i hi j hj hs ↦ ?_⟩ (empty_iff h hb))))
  · rintro ⟨n, hn, h1, h2, h3, h4⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, (stemF_iff fun _ _ ↦ stF_iff).mp h1, fun i j hs ↦ ?_, fun x hx ↦ ?_,
      fun ζ ν hx ↦ ?_⟩
    · exact stF_iff.mp (h2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) (stF_iff.mpr hs))
    · obtain ⟨ζ, ν, rfl⟩ := hb x hx
      have := mem_of_pr h hx
      exact (prF_iff h this.1 this.2).mp
        (h3 ζ this.1 ν this.2 ((prF_iff h this.1 this.2).mpr hx))
    · have := mem_of_pr h hx
      exact (followsF_iff h fun _ _ ↦ stF_iff).mp
        (h4 ζ this.1 ν this.2 ((prF_iff h this.1 this.2).mpr hx))
  · rintro ⟨n, h1, h2, h3, h4⟩
    refine ⟨_, zfNat_mem_omega n, (stemF_iff fun _ _ ↦ stF_iff).mpr h1, fun i hi j hj hs ↦ ?_,
      fun ζ hζ ν hν hx ↦ ?_, fun ζ hζ ν hν hx ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact stF_iff.mpr (h2 i j (stF_iff.mp hs))
    · exact (prF_iff h hζ hν).mpr (h3 ((prF_iff h hζ hν).mp hx))
    · exact (followsF_iff h fun _ _ ↦ stF_iff).mpr (h4 ζ ν ((prF_iff h hζ hν).mp hx))
  · exact h' _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) (stF_iff.mpr hs)
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact h' i j (stF_iff.mp hs)

end Presentation

end TopologyByExample.Forcing.Tower
