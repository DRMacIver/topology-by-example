/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.Instances.CantorSet
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos

/-!
# Finite powers of a set of `ℵ₁` reals under Martin's axiom

Assume Martin's axiom for `σ`-centred posets and the failure of the continuum hypothesis. Then
every subset of a set of `ℵ₁` reals is a relative `F_σ` set (Silver). We apply this to the finite
powers of a set of points `x α` of the Cantor set, `α < ω₁`, and state the result in terms of
radii: two complementary sets of `m`-tuples have separated neighbourhoods, and a countable
partition of the set of `m`-tuples has a point-finite open expansion.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QSetPowers

/-- The first `m` terms of the sequences `f` and `g` have the same first `k` bits in the
coding `x`. -/
@[expose] public def Close {Ω : Type} (x : Ω → ℕ → Bool) (m k : ℕ) (f g : ℕ → Ω) : Prop :=
  ∀ i < m, ∀ n < k, x (f i) n = x (g i) n

public theorem Close.mono {Ω : Type} {x : Ω → ℕ → Bool} {m m' k k' : ℕ} {f g : ℕ → Ω}
    (h : Close x m k f g) (hm : m' ≤ m) (hk : k' ≤ k) : Close x m' k' f g :=
  fun i hi n hn ↦ h i (hi.trans_le hm) n (hn.trans_le hk)

public theorem Close.symm {Ω : Type} {x : Ω → ℕ → Bool} {m k : ℕ} {f g : ℕ → Ω}
    (h : Close x m k f g) : Close x m k g f := fun i hi n hn ↦ (h i hi n hn).symm

/-- A set of sequences depends on the first `m` terms. -/
@[expose] public def Depends {Ω : Type} {A : Type*} (m : ℕ) (S : (ℕ → Ω) → A) : Prop :=
  ∀ f g : ℕ → Ω, (∀ i < m, f i = g i) → S f = S g

variable {Ω : Type} {x : Ω → ℕ → Bool}

/-- A continuous injection of a finite power of the Cantor set into the line. -/
private theorem exists_embedding (m : ℕ) :
    ∃ e : (Fin m → ℕ → Bool) → ℝ, Continuous e ∧ Function.Injective e := by
  let g : (Fin m → ℕ → Bool) → ℕ → Bool := fun p k ↦
    if h : k.unpair.1 < m then p ⟨_, h⟩ k.unpair.2 else false
  have hg : Continuous g := by
    refine continuous_pi fun k ↦ ?_
    by_cases h : k.unpair.1 < m
    · simp only [g, dite_eq_left h]
      fun_prop
    · simp only [g, dite_eq_right h]
      fun_prop
  refine ⟨fun p ↦ (cantorSetHomeomorphNatToBool.symm (g p) : ℝ),
    continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hg),
    fun p q h ↦ ?_⟩
  have h1 : g p = g q := cantorSetHomeomorphNatToBool.symm.injective (Subtype.val_injective h)
  funext i n
  have h2 := congrFun h1 (Nat.pair i n)
  simpa [g] using h2

/-- A tuple outside a closed set has a neighbourhood outside it. -/
private theorem exists_radius {m : ℕ} {C : Set (Fin m → ℕ → Bool)} (hC : IsClosed C)
    {p : Fin m → ℕ → Bool} (hp : p ∉ C) :
    ∃ k, ∀ q : Fin m → ℕ → Bool, (∀ i, ∀ n < k, q i n = p i n) → q ∉ C := by
  by_contra! hcon
  choose q hq hqC using hcon
  refine hp (hC.mem_of_tendsto (f := q) (b := atTop) ?_ (.of_forall hqC))
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_pi_nhds.mpr fun n ↦ ?_
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop n] with k hk using (hq k i n hk).symm

/-- Every set of `m`-tuples is a countable union of relatively closed sets. -/
private theorem exists_layers (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Function.Injective x)
    (hΩ : #Ω = ℵ₁) (m : ℕ) (S : Set (Fin m → Ω)) :
    ∃ P : ℕ → Set (Fin m → ℕ → Bool), (∀ n, IsClosed (P n)) ∧
      ∀ s : Fin m → Ω, s ∈ S ↔ ∃ n, (fun i ↦ x (s i)) ∈ P n := by
  obtain ⟨e, he, hinj⟩ := exists_embedding m
  let φ : (Fin m → Ω) → ℝ := fun s ↦ e fun i ↦ x (s i)
  have hφ : Function.Injective φ := fun s t h ↦ by
    funext i
    exact hx (congrFun (hinj h) i)
  have hcard : #(range φ) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [← power_def, hΩ, mk_fin]
    exact power_nat_le (aleph0_le_aleph 1)
  obtain ⟨P, hP, hS⟩ := GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch hMA hCH hcard
    (image_subset_range φ S)
  refine ⟨fun n ↦ e ⁻¹' P n, fun n ↦ (hP n).preimage he, fun s ↦ ?_⟩
  rw [← hφ.mem_set_image, hS]
  simp only [mem_iUnion, mem_inter_iff, mem_range_self, and_true]
  rfl

/-- Under Martin's axiom complementary sets of `m`-tuples have separated neighbourhoods. -/
public theorem exists_separating (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Function.Injective x)
    (hΩ : #Ω = ℵ₁) (m : ℕ) {S : (ℕ → Ω) → Prop} (hS : Depends m S) :
    ∃ k : (ℕ → Ω) → ℕ, ∀ f g, S f → ¬ S g → ¬ Close x m (max (k f) (k g)) f g := by
  classical
  have hne : Nonempty Ω := mk_ne_zero_iff.mp (by rw [hΩ]; exact (aleph_pos 1).ne')
  let o : Ω := Classical.arbitrary Ω
  let ext (s : Fin m → Ω) : ℕ → Ω := fun i ↦ if h : i < m then s ⟨i, h⟩ else o
  have hext (f : ℕ → Ω) : S (ext fun i ↦ f i) = S f := hS _ _ fun i hi ↦ by
    simp only [ext, dite_eq_left hi]
  obtain ⟨P, hP, hPS⟩ := exists_layers hMA hCH hx hΩ m {s | S (ext s)}
  obtain ⟨Q, hQ, hQS⟩ := exists_layers hMA hCH hx hΩ m {s | S (ext s)}ᶜ
  let v (f : ℕ → Ω) : Fin m → ℕ → Bool := fun i ↦ x (f i)
  have hSP f : S f ↔ ∃ n, v f ∈ P n := by
    rw [← hPS fun i ↦ f i, mem_ofPred_eq, hext]
  have hSQ f : ¬ S f ↔ ∃ n, v f ∈ Q n := by
    rw [← hQS fun i ↦ f i, mem_compl_iff, mem_ofPred_eq, hext]
  have hk f : ∃ k N : ℕ, (S f → (∃ n ≤ N, v f ∈ P n) ∧ ∀ g, Close x m k f g → ∀ n ≤ N, v g ∉ Q n) ∧
      (¬ S f → (∃ n ≤ N, v f ∈ Q n) ∧ ∀ g, Close x m k f g → ∀ n ≤ N, v g ∉ P n) := by
    have key (R : ℕ → Set (Fin m → ℕ → Bool)) (hR : ∀ n, IsClosed (R n)) (N : ℕ)
        (hf : ∀ n, v f ∉ R n) : ∃ k, ∀ g, Close x m k f g → ∀ n ≤ N, v g ∉ R n := by
      obtain ⟨k, hk⟩ := exists_radius ((finite_Iic N).isClosed_biUnion fun n _ ↦ hR n)
        (p := v f) (by simpa using fun n _ ↦ hf n)
      refine ⟨k, fun g hg n hn h ↦ hk (v g) (fun i n hn ↦ (hg i i.isLt n hn).symm)
        (mem_biUnion hn h)⟩
    by_cases hf : S f
    · obtain ⟨N, hN⟩ := (hSP f).mp hf
      obtain ⟨k, hk⟩ := key Q hQ N fun n hn ↦ (hSQ f).mpr ⟨n, hn⟩ hf
      exact ⟨k, N, fun _ ↦ ⟨⟨N, le_rfl, hN⟩, hk⟩, fun h ↦ (h hf).elim⟩
    · obtain ⟨N, hN⟩ := (hSQ f).mp hf
      obtain ⟨k, hk⟩ := key P hP N fun n hn ↦ hf ((hSP f).mpr ⟨n, hn⟩)
      exact ⟨k, N, fun h ↦ (hf h).elim, fun _ ↦ ⟨⟨N, le_rfl, hN⟩, hk⟩⟩
  choose k N hk using hk
  refine ⟨k, fun f g hf hg hfg ↦ ?_⟩
  obtain ⟨⟨a, ha, hfa⟩, h1⟩ := (hk f).1 hf
  obtain ⟨⟨b, hb, hgb⟩, h2⟩ := (hk g).2 hg
  obtain h | h := le_total (N f) (N g)
  · exact h2 f (hfg.symm.mono le_rfl (le_max_right _ _)) a (ha.trans h) hfa
  · exact h1 g (hfg.mono le_rfl (le_max_left _ _)) b (hb.trans h) hgb

/-- Under Martin's axiom a countable partition of the set of `m`-tuples has a point-finite open
expansion. -/
public theorem exists_pointFinite (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Function.Injective x)
    (hΩ : #Ω = ℵ₁) (m : ℕ) {ν : (ℕ → Ω) → ℕ} (hν : Depends m ν) :
    ∃ k : (ℕ → Ω) → ℕ, ∀ g, ∃ N, ∀ f, N ≤ ν f → ¬ Close x m (k f) f g := by
  choose r hr using fun M : ℕ ↦ exists_separating hMA hCH hx hΩ m (S := fun f ↦ ν f = M)
    fun f g h ↦ congrArg (· = M) (hν f g h)
  refine ⟨fun f ↦ (Finset.range (ν f)).sup (fun M ↦ r M f) ⊔ ν f, fun g ↦
    ⟨max (r (ν g) g) (ν g + 1), fun f hf h ↦ ?_⟩⟩
  have h1 : ν g < ν f := (le_max_right _ _).trans hf
  refine hr (ν g) g f rfl h1.ne' (h.symm.mono le_rfl (max_le ?_ ?_))
  · exact ((le_max_left _ _).trans hf).trans le_sup_right
  · exact (Finset.le_sup (f := fun M ↦ r M f) (Finset.mem_range.mpr h1)).trans le_sup_left

/-- There are `ℵ₁` distinct points of the Cantor set. -/
public theorem exists_points : ∃ x : OmegaOne → ℕ → Bool, Function.Injective x := by
  have h : #OmegaOne ≤ #(ℕ → Bool) := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    simpa using aleph_one_le_continuum
  obtain ⟨x⟩ := (Cardinal.le_def _ _).mp h
  exact ⟨x, x.injective⟩

public theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

end TopologyByExample.OpenProblems.Resolved.QSetPowers
