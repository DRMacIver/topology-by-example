/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Algebra.Group.ZPow
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Topology.Sequences

/-!
# Prescribing limits of powers and simultaneous circle tests

A useful feature of the compact shift in the solution to Glasner's question is
that we can approximate the generator while any countable list of rotations
returns to the identity. In a first countable monothetic group this also
allows arbitrary target powers and arithmetic progressions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample.GlasnerStudy

variable {G : Type*} [Group G] [TopologicalSpace G] {t : G}

/-- Powers approaching the generator while every one of a prescribed sequence
of rotations approaches the identity. -/
@[expose] def Simultaneous (t : G) : Prop :=
  ∀ α : ℕ → AddCircle (1 : ℝ), ∃ u : ℕ → ℤ,
    Tendsto (fun k ↦ t ^ u k) atTop (𝓝 t) ∧
      ∀ j, Tendsto (fun k ↦ u k • α j) atTop (𝓝 0)

/-- A continuous character sends the generator to the identity, hence vanishes
on the whole group when the powers are dense. -/
theorem Simultaneous.trivial_characters (hs : Simultaneous t)
    (hd : DenseRange (fun n : ℤ ↦ t ^ n)) (χ : G →* Circle) (hc : Continuous χ) :
    χ = 1 := by
  obtain ⟨a, ha⟩ := (AddCircle.homeomorphCircle (T := 1) one_ne_zero).surjective (χ t)
  rw [AddCircle.homeomorphCircle_apply] at ha
  obtain ⟨u, hu, h⟩ := hs (fun _ ↦ a)
  have ht : χ t = 1 := by
    apply tendsto_nhds_unique ((hc.tendsto _).comp hu)
    change Tendsto (fun k ↦ χ (t ^ u k)) atTop (𝓝 1)
    simp_rw [map_zpow, ← ha, ← AddCircle.toCircle_zsmul]
    simpa [Function.comp_def] using (AddCircle.continuous_toCircle.tendsto _).comp (h 0)
  have he : (fun g ↦ χ g) = (fun _ ↦ (1 : Circle)) :=
    hd.equalizer hc continuous_const (funext fun n ↦ by simp [ht])
  exact MonoidHom.ext (congrFun he)

variable [IsTopologicalGroup G]

/-- Any target power and any common multiplier for the test angles can be
specified independently. -/
theorem Simultaneous.translate (hs : Simultaneous t)
    (α : ℕ → AddCircle (1 : ℝ)) (m r : ℤ) :
    ∃ v : ℕ → ℤ, Tendsto (fun k ↦ t ^ v k) atTop (𝓝 (t ^ r)) ∧
      ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j)) := by
  obtain ⟨u, hu, ht⟩ := hs α
  refine ⟨fun k ↦ m + (r - m) * u k, ?_, fun j ↦ ?_⟩
  · simp_rw [zpow_add, zpow_mul' t (r - m)]
    simpa only [← zpow_add, add_sub_cancel] using (hu.zpow (r - m)).const_mul (t ^ m)
  · simp_rw [add_zsmul, mul_zsmul]
    simpa only [smul_zero, add_zero] using ((ht j).zsmul (r - m)).const_add (m • α j)

/-- In a first countable group, prescribed limits can be any group element
and the test values at any one integer. -/
theorem Simultaneous.interpolate [FirstCountableTopology G] (hs : Simultaneous t)
    (hd : DenseRange (fun n : ℤ ↦ t ^ n)) (α : ℕ → AddCircle (1 : ℝ)) (m : ℤ) (g : G) :
    ∃ v : ℕ → ℤ, Tendsto (fun k ↦ t ^ v k) atTop (𝓝 g) ∧
      ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j)) := by
  let p (n : ℤ) := (t ^ n, fun j ↦ n • α j)
  let f (x : G) := (x, fun j ↦ m • α j)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have he : f g ∈ closure (range p) := by
    apply closure_minimal _ (isClosed_closure.preimage hf) (hd g)
    rintro _ ⟨n, rfl⟩
    obtain ⟨u, hu, ht⟩ := hs.translate α m n
    exact mem_closure_iff_seq_limit.mpr
      ⟨p ∘ u, fun k ↦ mem_range_self (u k), hu.prodMk_nhds (tendsto_pi_nhds.mpr ht)⟩
  obtain ⟨x, hx, h⟩ := mem_closure_iff_seq_limit.mp he
  choose v hv using hx
  have h' : p ∘ v = x := funext hv
  rw [← h'] at h
  exact ⟨v, (continuous_fst.tendsto _).comp h,
    tendsto_pi_nhds.mp ((continuous_snd.tendsto _).comp h)⟩

/-- A convergent sequence of multiples of an angle of order `q` eventually
has the prescribed residue modulo `q`. -/
theorem eventually_dvd_sub {q : ℕ} (hq : 0 < q) {m : ℤ} {u : ℕ → ℤ}
    (h : Tendsto (fun k ↦ u k • ((1 / q : ℝ) : AddCircle (1 : ℝ))) atTop
      (𝓝 (m • ((1 / q : ℝ) : AddCircle (1 : ℝ))))) :
    ∀ᶠ k in atTop, (q : ℤ) ∣ u k - m := by
  let a : AddCircle (1 : ℝ) := ((1 / q : ℝ) : AddCircle (1 : ℝ))
  have he : addOrderOf a = q := AddCircle.addOrderOf_period_div hq
  have ha : IsOfFinAddOrder a := addOrderOf_pos_iff.mp (he.symm ▸ hq)
  have : Finite (AddSubgroup.zmultiples a) := ha.finite_zmultiples
  have hf : ((AddSubgroup.zmultiples a : Set (AddCircle (1 : ℝ))) \ {m • a}).Finite :=
    (Set.toFinite _).sdiff
  have hn : (m • a) ∈ ((AddSubgroup.zmultiples a : Set (AddCircle (1 : ℝ))) \ {m • a})ᶜ :=
    fun hx ↦ hx.2 rfl
  filter_upwards [h.eventually (hf.isClosed.isOpen_compl.mem_nhds hn)] with k hk
  have hu : u k • a = m • a :=
    by_contra fun hne ↦ hk ⟨AddSubgroup.mem_zmultiples_iff.mpr ⟨_, rfl⟩, hne⟩
  rw [← he, addOrderOf_dvd_iff_zsmul_eq_zero, sub_zsmul, hu, add_neg_cancel]

/-- Every positive power of such a topological generator generates densely. -/
theorem Simultaneous.dense_pow [FirstCountableTopology G] (hs : Simultaneous t)
    (hd : DenseRange (fun n : ℤ ↦ t ^ n)) {q : ℕ} (hq : 0 < q) :
    DenseRange (fun n : ℤ ↦ (t ^ q) ^ n) := by
  intro g
  obtain ⟨u, hu, h⟩ := hs.interpolate hd (fun _ ↦ ((1 / q : ℝ) : AddCircle (1 : ℝ))) 0 g
  apply mem_closure_of_tendsto hu
  filter_upwards [eventually_dvd_sub hq (h 0)] with k hk
  rw [sub_zero] at hk
  obtain ⟨n, hn⟩ := hk
  exact ⟨n, by rw [hn, zpow_mul, zpow_natCast]⟩

/-- In a nontrivial Hausdorff group the powers are distinct. -/
theorem Simultaneous.injective [FirstCountableTopology G] [T2Space G] [Nontrivial G]
    (hs : Simultaneous t) (hd : DenseRange (fun n : ℤ ↦ t ^ n)) :
    Function.Injective (fun n : ℤ ↦ t ^ n) := by
  apply injective_zpow_iff_not_isOfFinOrder.mpr
  intro hf
  obtain ⟨q, hq, he⟩ := isOfFinOrder_iff_pow_eq_one.mp hf
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  have h := hs.dense_pow hd hq g
  simp [he, hg] at h

end TopologyByExample.GlasnerStudy
