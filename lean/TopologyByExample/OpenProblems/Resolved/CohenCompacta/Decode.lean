/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Criterion
public import TopologyByExample.Forcing.CohenSymmetry.Maps

/-!
# Reading simultaneous splitting on ordinary reals

Encode relations by sets of ordered pairs and countable-valued operations
by functions with an extra natural number argument. Read each Cohen row
as a Boolean colouring of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.SmallSplitting

open BinarySplitting TransitiveModel Set Cardinal
open CohenSymmetry (Coding)

variable {κ E D B G L F : ZFSet.{0}} (e : Coding Code κ)

/-- Code the real index set by a set of size continuum. -/
private theorem codes
    (h : HasInjectionIn univ κ (powersetIn univ ZFSet.omega))
    (h' : HasInjectionIn univ (powersetIn univ ZFSet.omega) κ) : Nonempty (Coding Code κ) := by
  let d := Coding.small κ
  obtain ⟨f⟩ := (d.injection_iff Coding.reals).mp h
  obtain ⟨g⟩ := (Coding.reals.injection_iff d).mp h'
  obtain ⟨a⟩ := Function.Embedding.antisymm g f
  refine ⟨d.enc ∘ a, d.inj.comp a.injective, fun x ↦ d.mem _, fun z hz ↦ ?_⟩
  obtain ⟨x, rfl⟩ := d.onto z hz
  exact ⟨a.symm x, by simp⟩

private theorem read_countable (h : IsCountableIn univ L) : (e.pre L).Countable := by
  have hs : e.image (e.pre L) ⊆ L := by
    intro z hz
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
    exact x.property
  exact countable_iff_nonempty_embedding.mpr
    (((e.restrict (e.pre L)).injection_iff Coding.naturals).mp
      (isCountableIn_of_subset (mem_univ _) (mem_univ _) hs h))

private def pairCode (p : Code × ℕ) := ZFSet.pair (e.enc p.1) (zfNat p.2)

private theorem pair_injective : Function.Injective (pairCode e) := fun _ _ h ↦
  Prod.ext (e.inj (ZFSet.pair_inj.mp h).1) (zfNat_injective (ZFSet.pair_inj.mp h).2)

/-- A relation as a set of ordered pairs. -/
private def rel (R : Set (Code × ℕ)) := (Coding.ofInjection (pair_injective e)).image R

private theorem pair_mem_rel {R : Set (Code × ℕ)} {x : Code} {n : ℕ} :
    ZFSet.pair (e.enc x) (zfNat n) ∈ rel e R ↔ (x, n) ∈ R :=
  (Coding.ofInjection (pair_injective e)).mem_image (x := (x, n))

private theorem rel_countable {R : Set (Code × ℕ)} (hr : R.Countable) :
    IsCountableIn univ (rel e R) :=
  (((Coding.ofInjection (pair_injective e)).restrict R).injection_iff Coding.naturals).mpr
    (countable_iff_nonempty_embedding.mp hr)

private theorem rel_pairs (R : Set (Code × ℕ)) :
    ∀ z ∈ rel e R, ∃ x ∈ κ, ∃ n ∈ ZFSet.omega, z = ZFSet.pair x n := by
  intro z hz
  obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨_, e.mem p.val.1, _, zfNat_mem_omega p.val.2, rfl⟩

private def input (p : Finset Code × ℕ) := ZFSet.pair (e.image p.1) (zfNat p.2)

private theorem input_injective : Function.Injective (input e) := by
  intro p q h
  exact Prod.ext (Finset.coe_injective (e.power.inj (ZFSet.pair_inj.mp h).1))
    (zfNat_injective (ZFSet.pair_inj.mp h).2)

/-- Countable-valued operations are covered by ordinary functions on coded inputs. -/
private theorem encode_operation (hc : Covers univ ZFSet.omega κ E)
    (H : Finset Code → Set Code) (hh : ∀ F, (H F).Countable) :
    ∃ U, ZFSet.IsFunc E κ U ∧ ∀ L, Closed univ ZFSet.omega κ U L →
      ∀ f : Finset Code, (↑f : Set Code) ⊆ e.pre L → H f ⊆ e.pre L := by
  classical
  choose a ha using fun f ↦ countable_iff_exists_subset_range.mp (hh f)
  let b := Function.extend (input e) (fun p ↦ a p.1 p.2) (fun _ ↦ ∅)
  let c := Coding.small E
  refine ⟨_, c.relation_func e (b ∘ c.enc), ?_⟩
  intro L hl f hf y hy
  obtain ⟨n, rfl⟩ := ha f hy
  have hfin := finiteAt_iff.mpr (e.image_finite (Finset.finite_toSet f))
  have hi : input e (f, n) ∈ E :=
    hc _ (mem_univ _) hfin (e.image_sub _) _ (zfNat_mem_omega n)
  obtain ⟨x, hx⟩ := c.onto _ hi
  have hs : e.image f ⊆ L := by
    intro z hz
    obtain ⟨u, rfl⟩ := ZFSet.mem_range.mp hz
    exact hf u.property
  apply hl _ (mem_univ _) hfin hs _ (zfNat_mem_omega n) _ (e.mem _)
  change ZFSet.pair (input e (f, n)) _ ∈ _
  rw [← hx, c.mem_relation, Function.comp_apply, hx]
  exact congrArg e.enc ((input_injective e).extend_apply _ _ (f, n))

/-- Read a Boolean row from a generic set. -/
private def row (G : ZFSet.{0}) (i : Code) (n : ℕ) : Bool := by
  classical
  exact decide (Paint G (e.enc i) (zfNat n) ∅)

private theorem read_split (hl : L ⊆ κ) (P : Set Code)
    (hp : ∀ x ∈ L, x ∈ e.image P ↔ Hit F G x)
    {R : Set (Code × ℕ)} {i : Code}
    (hs : Split ZFSet.omega ∅ G F L (rel e R) (e.enc i)) :
    SplitsImage (row e G i) R (P ∩ e.pre L) := by
  have hn (n : ℕ) : ImageAt G F L (rel e R) (zfNat n) ↔ n ∈ numbers R (P ∩ e.pre L) := by
    constructor
    · rintro ⟨z, hz, hzr, hh⟩
      obtain ⟨x, rfl⟩ := e.onto z (hl hz)
      exact ⟨x, ⟨e.mem_image.mp ((hp _ hz).mpr hh), hz⟩, (pair_mem_rel e).mp hzr⟩
    · rintro ⟨x, ⟨hx, hxl⟩, hxr⟩
      exact ⟨_, hxl, (pair_mem_rel e).mpr hxr, (hp _ hxl).mp (e.mem_image.mpr hx)⟩
  intro hinf b
  have ha : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      m ∈ n ∧ ImageAt G F L (rel e R) n := by
    intro m hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hx, hlt⟩ := hinf.exists_gt k
    exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hlt, (hn n).mpr hx⟩
  refine infinite_of_forall_exists_gt fun m ↦ ?_
  obtain ⟨ht, hf⟩ := hs ha _ (zfNat_mem_omega m)
  cases b with
  | false =>
    obtain ⟨z, hz, hlt, hm, hc⟩ := hf
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨n, ⟨(hn n).mp hm, by simp [row, hc]⟩, zfNat_mem_iff.mp hlt⟩
  | true =>
    obtain ⟨z, hz, hlt, hm, hc⟩ := ht
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨n, ⟨(hn n).mp hm, by simp [row, hc]⟩, zfNat_mem_iff.mp hlt⟩

include e in
private theorem read_rows (hc : Covers univ ZFSet.omega κ E)
    (hs : Select univ ZFSet.omega κ E D B G)
    (hu : Uniform univ ZFSet.omega ∅ κ D B G) :
    ∃ S : Rows, S.Splitting := by
  classical
  have hex (R : Set (Code × ℕ)) :
      ∃ A : Set Code, A.Countable ∧ (R.Countable →
        ∀ L ∈ D, ∀ F ∈ B, ∀ i : Code, e.enc i ∉ L → i ∉ A →
          Clean ZFSet.omega F L (e.enc i) → Split ZFSet.omega ∅ G F L (rel e R) (e.enc i)) := by
    by_cases hr : R.Countable
    · obtain ⟨A, _, ha, h⟩ := hu _ (mem_univ _) (rel_pairs e R) (rel_countable e hr)
      exact ⟨_, read_countable e ha, fun _ L hl F hf i ↦ h L hl F hf _ (e.mem i)⟩
    exact ⟨∅, countable_empty, fun h ↦ (hr h).elim⟩
  choose bad hbad hb using hex
  refine ⟨⟨row e G, bad, fun R _ ↦ hbad R⟩, ?_⟩
  intro P Q H hh
  obtain ⟨U, hf, hu'⟩ := encode_operation e hc H hh
  obtain ⟨L, hl, hsub, hcnt, hcl, hp, hq⟩ := hs _ (mem_univ _) _ (mem_univ _)
    (e.image_sub P) (e.image_sub Q) U (mem_univ _) hf
  refine ⟨e.pre L, read_countable e hcnt, hu' L hcl, ?_⟩
  intro R hr i hi hia
  have split (A : Set Code) (ha : Capture ZFSet.omega κ B G (e.image A) L) :
      SplitsImage (row e G i) R (A ∩ e.pre L) := by
    obtain ⟨F, hF, hhit, hclean⟩ := ha
    exact read_split e hsub A hhit
      (hb R hr L hl F hF i hi hia (hclean _ (e.mem i) hi))
  exact ⟨split P hp, split Q hq⟩

/-- Read the two conditions in the ambient universe. -/
theorem realHypothesis (h : CohenHypothesis) : RealHypothesis := by
  obtain ⟨hp, _, _, rfl, _, _, rfl, V, _, hv, κ, _, E, _, D, _, B, _, G, _,
    hc, hc', hcov, hs, hu⟩ := h
  have he : V = powersetIn univ ZFSet.omega :=
    ZFSet.ext fun z ↦ (hv z (mem_univ _)).trans mem_powersetIn_univ.symm
  subst V
  obtain ⟨d⟩ := codes hc hc'
  refine ⟨le_antisymm ?_ ?_, read_rows d hcov hs hu⟩
  · rw [PowerAleph1EqContinuumIn, hasInjectionIn_univ_iff, powersetIn_univ,
      powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ, card_powerset_omega] at hp
    exact hp
  · rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)

/-- The Cohen hypothesis supplies the requested compact Hausdorff space. -/
theorem chFrontier12 (h : CohenHypothesis) :
    OpenProblems.FrontierMined.ChFrontier12CardLeCAndNotSeqCompactAndT5 :=
  chFrontier12_of_reals (realHypothesis h)

end TopologyByExample.Forcing.SmallSplitting
