/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSampling.Trace
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# A sample of a limit of relations

Let the conditions of a poset, represented by sets of positive measure, force a relation on `ω₁`.
Along a uniform ultrafilter of the model, the probabilities that all members of a finite set `t` are
related to `η` converge. Let the poset also provide a random threshold for each countable ordinal,
independent of the part of the poset which decides the relation. Then, for almost every point `x` of
the probability space, the extension by the generic filter of `x` contains a set `A x` of countable
ordinals such that the probability of `t ⊆ A x` is the limit, for each finite set `t`, also inside
the events which do not depend on the thresholds.

The set is defined by recursion. The thresholds and the sets of conditions which compare measures
belong to the model, so the recursion can be carried out in the extension.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter
open scoped Topology

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

open Classical in
/-- The law of the sample, for a well-founded strict total order. -/
private theorem law_of_relation {X ι : Type*} [DecidableEq ι]
    {mS m0 : MeasurableSpace X} {μ : Measure X}
    [IsProbabilityMeasure μ] {f : Finset ι → Finset ι → X → ℝ} {B : ι → Set X}
    {F : ι → ℕ → Finset ι} {mp : ι → MeasurableSpace X} {d : ι → ℕ → ℕ → Set X}
    {r : ι → ι → Prop} (htri : ∀ a b, r a b ∨ a = b ∨ r b a) (htr : ∀ a b c, r a b → r b c → r a c)
    (hwf : WellFounded r) (hmS : mS ≤ m0) (hf : Sampling.IsPatternDensity μ mS f)
    (hF : ∀ ξ, Monotone (F ξ)) (hFlt : ∀ ξ ζ, r ζ ξ ↔ ∃ n, ζ ∈ F ξ n) (hmp : ∀ ξ, mS ≤ mp ξ)
    (hm : ∀ ξ, mp ξ ≤ m0) (hd : ∀ ξ, Sampling.IsScale μ (mp ξ) (d ξ))
    (hB : ∀ ξ ζ, r ζ ξ → MeasurableSet[mp ξ] (B ζ)) (hBm : ∀ ξ, MeasurableSet (B ξ))
    (h2 : ∀ ξ, ∀ᵐ x ∂μ, ∀ m i, x ∈ d ξ m i → (∃ᶠ n in atTop,
      Sampling.dya m i * f ((F ξ n).filter (x ∈ B ·)) (F ξ n) x <
        f (insert ξ ((F ξ n).filter (x ∈ B ·))) (insert ξ (F ξ n)) x) → x ∈ B ξ)
    (h3 : ∀ ξ, ∀ᵐ x ∂μ, x ∈ B ξ → ∃ m i, x ∈ d ξ m i ∧ ∃ᶠ n in atTop,
      Sampling.dya m i * f ((F ξ n).filter (x ∈ B ·)) (F ξ n) x ≤
        f (insert ξ ((F ξ n).filter (x ∈ B ·))) (insert ξ (F ξ n)) x) (t : Finset ι) :
    Sampling.Law μ mS B f t := by
  have hirr (a : ι) : ¬ r a a := hwf.irrefl.irrefl a
  let _ : LinearOrder ι :=
    { le := fun a b ↦ a = b ∨ r a b
      lt := r
      le_refl := fun a ↦ .inl rfl
      le_trans := by
        rintro a b c (rfl | h1) (rfl | h2)
        exacts [.inl rfl, .inr h2, .inr h1, .inr (htr _ _ _ h1 h2)]
      lt_iff_le_not_ge := fun a b ↦ ⟨fun h ↦ ⟨.inr h, fun h' ↦ h'.elim (fun h' ↦ hirr _ (h' ▸ h))
        fun h' ↦ hirr _ (htr _ _ _ h h')⟩, fun ⟨h1, h2⟩ ↦ h1.resolve_left fun h ↦ h2 (.inl h.symm)⟩
      le_antisymm := by
        rintro a b (rfl | h1) (h2 | h2)
        exacts [rfl, rfl, h2.symm, (hirr _ (htr _ _ _ h1 h2)).elim]
      le_total := fun a b ↦ by
        rcases htri a b with h | h | h
        exacts [.inl (.inr h), .inl (.inl h), .inr (.inr h)]
      toDecidableLE := Classical.decRel _
      toDecidableEq := inferInstance }
  have : WellFoundedLT ι := ⟨hwf.apply⟩
  exact Sampling.law_of_threshold hmS hf hF (fun ξ ζ ↦ hFlt ξ ζ) hmp hm hd (fun ξ ζ h ↦ hB ξ ζ h)
    hBm h2 h3 t

section Step

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {E D h U T : ZFSet.{u}}

/-- The event that the threshold for `ξ` lies below `i / 2 ^ k`. -/
@[expose] def thrEvent (D : ZFSet.{u}) (ξ : Idx M.carrier) (k i : ℕ) : Set m.X :=
  m.event fun p ↦ ZFSet.pair p (ZFSet.pair ξ.val (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))) ∈ D

/-- The `σ`-algebra of the conditions in `Q` and the thresholds for the elements of `ξ`. -/
@[expose, instance_reducible] def past (hQ : IsSubRep m Q) (D : ZFSet.{u}) (ξ : Idx M.carrier) :
    MeasurableSpace m.X :=
  hQ.rep.sigma ⊔ ⨆ (ζ : Idx M.carrier) (_ : ζ.val ∈ ξ.val),
    MeasurableSpace.generateFrom (Set.range fun q : ℕ × ℕ ↦ thrEvent m D ζ q.1 q.2)

/-- The set `D` gives a random threshold for each countable ordinal, independent of the conditions
in `Q` and of the other thresholds. -/
structure IsThreshold (hQ : IsSubRep m Q) (D : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : D ∈ M.carrier
  /-- The set only mentions dyadic numbers. -/
  dyadic : ∀ p ξ a b, ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair a b)) ∈ D →
    ∃ k i : ℕ, a = zfNat i ∧ b = zfNat (2 ^ k)
  /-- The events are a scale which is independent of the past. -/
  scale : ∀ ξ, Sampling.IsScale m.μ (past m hQ D ξ) (thrEvent m D ξ)

/-- One step of the recursion: whether `ξ` belongs to the sample is determined by the trace `Y` of
the sample on `ξ`, the threshold and the comparison of the limits of measures. -/
private def Step (M : Set ZFSet.{u}) [TransitiveModel M] (D h T : ZFSet.{u}) (G : ZFSet.{u} → Prop)
    (ξ : ZFSet.{u}) (Y : ZFSet.{u} → Prop) : Prop :=
  ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    (∃ p, G p ∧ ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair a b)) ∈ D) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∃ s ∈ powersetIn M (aleph1In M),
        (∀ ζ ∈ aleph1In M, ζ ∈ s ↔ Y ζ ∧ Below h ξ n ζ) ∧
          ∃ p, G p ∧ ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ (ZFSet.pair n (ZFSet.pair a b)))) ∈ T

/-- The countable ordinals in the sample. -/
private def InSample (M : Set ZFSet.{u}) [TransitiveModel M] (D h T : ZFSet.{u})
    (G : ZFSet.{u} → Prop) : ZFSet.{u} → Prop :=
  ZFSet.mem_wf.fix fun ξ IH ↦ Step M D h T G ξ fun ζ ↦ ∃ h : ζ ∈ ξ, IH ζ h

private theorem inSample_iff {M : Set ZFSet.{u}} [TransitiveModel M] {G : ZFSet.{u} → Prop}
    {ξ : ZFSet.{u}} :
    InSample M D h T G ξ ↔ Step M D h T G ξ fun ζ ↦ ζ ∈ ξ ∧ InSample M D h T G ζ := by
  have := ZFSet.mem_wf.fix_eq (C := fun _ ↦ Prop)
    (fun ξ IH ↦ Step M D h T G ξ fun ζ ↦ ∃ h : ζ ∈ ξ, IH ζ h) ξ
  rw [InSample, this]
  simp only [exists_prop]

/-- The sample belongs to the extension. -/
private theorem sample_mem {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hD : D ∈ M.carrier)
    (hh : h ∈ M.carrier) (hT : T ∈ M.carrier) :
    ZFSet.sep (InSample M.carrier D h T (· ∈ G)) (aleph1In M.carrier) ∈
      (M.extend P hG).carrier := by
  let N := (M.extend P hG).carrier
  let W := aleph1In M.carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm (p : ZFSet.{u}) : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hW : W ∈ N := hsub aleph1In_mem
  have hPw : powersetIn M.carrier W ∈ N := hsub (powersetIn_mem aleph1In_mem)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  have hDN := hsub hD
  have hhN := hsub hh
  have hTN := hsub hT
  let R (ξ r y : ZFSet.{u}) : Prop :=
    y = zfNat 1 ↔ Step M.carrier D h T (· ∈ G) ξ fun ζ ↦ ZFSet.pair ζ (zfNat 1) ∈ r
  have hR : Definable3 N R := by
    have h : Definable3 N (fun ξ r y ↦ y = zfNat 1 ↔ ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
        (∃ p ∈ genericSet P G, ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair a b)) ∈ D) ∧
          ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∃ s ∈ powersetIn M.carrier W,
            (∀ ζ ∈ W, ζ ∈ s ↔ ZFSet.pair ζ (zfNat 1) ∈ r ∧ ζ ∈ ξ ∧
              ∃ k ∈ n, ZFSet.pair (ZFSet.pair ξ ζ) k ∈ h) ∧ ∃ p ∈ genericSet P G,
                ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ (ZFSet.pair n (ZFSet.pair a b)))) ∈
                  T) := by zfdef
    refine h.of_iff fun ρ _ ↦ ?_
    simp only [hgm]
    rfl
  obtain ⟨S, hS, hSf, hrec⟩ := exists_recursion_of_definable hW isOrdinal_aleph1In h2 h02 hR
  have hSn := isFunction_of_isFunc hSf
  have key (ξ : ZFSet.{u}) : ξ ∈ W → (ZFSet.pair ξ (zfNat 1) ∈ S ↔
      InSample M.carrier D h T (· ∈ G) ξ) := by
    induction ξ using ZFSet.mem_wf.induction with
    | _ ξ ih =>
    intro hξ
    have hR' : R ξ (restrict S ξ) (apply S ξ) := by
      refine hrec ξ hξ ?_
      by_cases h : Step M.carrier D h T (· ∈ G) ξ
        fun ζ ↦ ZFSet.pair ζ (zfNat 1) ∈ restrict S ξ
      · exact ⟨_, h12, iff_of_true rfl h⟩
      · exact ⟨_, h02, iff_of_false h01 h⟩
    have hp := pair_apply_mem hSn ((dom_eq_of_isFunc hSf).symm ▸ hξ)
    have hS1 : ZFSet.pair ξ (zfNat 1) ∈ S ↔ apply S ξ = zfNat 1 :=
      ⟨fun h ↦ apply_eq_of_mem hSn h, fun h ↦ h ▸ hp⟩
    rw [hS1, inSample_iff]
    refine Iff.trans hR' (iff_of_eq (congrArg (Step M.carrier D h T (· ∈ G) ξ) ?_))
    funext ζ
    rw [eq_iff_iff, pair_mem_restrict]
    constructor
    · exact fun ⟨h1, h2⟩ ↦ ⟨h2, (ih ζ h2 (isOrdinal_aleph1In.isTransitive.mem_trans h2 hξ)).mp h1⟩
    · exact fun ⟨h2, h1⟩ ↦ ⟨(ih ζ h2 (isOrdinal_aleph1In.isTransitive.mem_trans h2 hξ)).mpr h1, h2⟩
  have hd : Definable1 N (fun ξ ↦ ZFSet.pair ξ (zfNat 1) ∈ S) := by zfdef
  have := sep_mem_of_definable hd hW
  convert this using 1
  ext ξ
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun hξ ↦ (key ξ hξ).symm

open Classical in
/-- Almost everywhere, the set of the model which compares limits of measures decides whether the
threshold `i / 2 ^ k` lies below the quotient of the densities. -/
private theorem ae_compare (hQ : IsSubRep m Q) (hE : E ∈ M.carrier)
    (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    (hU : IsUniformUltrafilterIn M.carrier U) {𝒰 : Ultrafilter ZFSet.{u}}
    (h𝒰 : ∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V) (hh : h ∈ M.carrier) (hT : IsDomSet m Q E h U T)
    {f : Finset (Idx M.carrier) → Finset (Idx M.carrier) → m.X → ℝ}
    (hf : Sampling.IsPatternDensity m.μ hQ.rep.sigma f)
    (hlim : ∀ s t C, MeasurableSet[hQ.rep.sigma] C → Tendsto (fun η ↦ m.μ.real
      (C ∩ Sampling.pat (relEvent m E · η) s t)) 𝒰 (𝓝 (∫ x in C, f s t x ∂m.μ)))
    {ξ : Idx M.carrier} {n : ℕ} {t σ : Finset (Idx M.carrier)}
    (ht : ∀ ζ, ζ ∈ t ↔ Below h ξ.val (zfNat n) ζ.val) {s : ZFSet.{u}} (hsM : s ∈ M.carrier)
    (hsW : s ⊆ aleph1In M.carrier) (hs : ∀ ζ : Idx M.carrier, ζ.val ∈ s ↔ ζ ∈ σ) (k i : ℕ) :
    (∀ᵐ x ∂m.μ, (∃ p ∈ m.pointFilter x, ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ.val (ZFSet.pair
        (zfNat n) (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))))) ∈ T) →
      Sampling.dya k i * f σ t x ≤ f (insert ξ σ) (insert ξ t) x) ∧
    ∀ᵐ x ∂m.μ, Sampling.dya k i * f σ t x < f (insert ξ σ) (insert ξ t) x →
      ∃ p ∈ m.pointFilter x, ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ.val (ZFSet.pair
        (zfNat n) (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))))) ∈ T := by
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWU : aleph1In M.carrier ∈ U := by
    rcases hU.ultra _ aleph1In_mem subset_rfl with h | h
    · exact h
    · obtain ⟨x, hx, -⟩ := hU.unbounded _ h _ omega_mem_aleph1In
      exact ((ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sdiff.mp hx).1).elim
  have hξt : ξ ∉ t := fun h' ↦ ZFSet.mem_irrefl _ ((ht ξ).mp h').1
  have hξM := trans hWM ξ.property
  have hnM : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  have hS (η : ZFSet.{u}) (hη : η ∈ aleph1In M.carrier) :
      IsRegularSet P (Trc P E h s ξ.val (zfNat n) η) :=
    isRegularSet_trc hE hr hh hsM hξM hnM (trans hWM hη)
  have hS' (η : ZFSet.{u}) (hη : η ∈ aleph1In M.carrier) :
      IsRegularSet P (TrcIn P E h s ξ.val (zfNat n) η) := (hS η hη).and (hr _)
  have hae (η : ZFSet.{u}) : ∀ᵐ x ∂m.μ, x ∈ m.event (Trc P E h s ξ.val (zfNat n) η) ↔
      x ∈ Sampling.pat (relEvent m E · η) σ t :=
    ae_event_trc hr ξ.property ht fun ζ _ ↦ (hs ζ).symm
  have hae' (η : ZFSet.{u}) (hη : η ∈ aleph1In M.carrier) :
      ∀ᵐ x ∂m.μ, x ∈ m.event (TrcIn P E h s ξ.val (zfNat n) η) ↔
        x ∈ Sampling.pat (relEvent m E · η) (insert ξ σ) (insert ξ t) := by
    filter_upwards [hae η, m.event_and (hS η hη) (hr (ZFSet.pair ξ.val η))] with x h1 h2
    refine h2.trans ((and_congr_left fun _ ↦ h1).trans ?_)
    change _ ∧ x ∈ relEvent m E ξ η ↔ _
    simp only [Sampling.pat, Set.mem_ofPred, Finset.mem_insert, forall_eq_or_imp, true_or,
      iff_true]
    rw [and_comm]
    refine and_congr_right fun _ ↦ forall₂_congr fun ζ hζ ↦ ?_
    have : ζ ≠ ξ := fun h ↦ hξt (h ▸ hζ)
    simp [this]
  have hev : ∀ᶠ η in 𝒰, η ∈ aleph1In M.carrier := h𝒰 _ hWU
  have hd : Definable2 M.carrier (Beats m (Trc P E h s ξ.val (zfNat n))
      (TrcIn P E h s ξ.val (zfNat n)) i (2 ^ k)) :=
    definable2_beats hE hh hsM hξM hnM i (2 ^ k)
  obtain ⟨h1, h2⟩ := ae_dominated hQ hU h𝒰 hS hS' hd (hf.meas σ t) (hf.meas _ _)
    (hf.nonneg _ _) (hf.le_one _ _) (hf.nonneg (insert ξ σ) (insert ξ t)) (hf.le_one _ _)
    (fun p hp ↦ (hlim σ t _ (hQ.rep.measurableSet_sigma hp)).congr fun η ↦
      measureReal_congr (by
        filter_upwards [hae η] with x hx
        exact and_congr_right fun _ ↦ hx.symm))
    (fun p hp ↦ (hlim _ _ _ (hQ.rep.measurableSet_sigma hp)).congr' (hev.mono fun η hη ↦
      measureReal_congr (by
        filter_upwards [hae' η hη] with x hx
        exact and_congr_right fun _ ↦ hx.symm)))
  have hEv (x : m.X) : (∃ p ∈ m.pointFilter x, ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ.val
      (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))))) ∈ T) ↔ ∃ p, Dominated m Q U
      (Trc P E h s ξ.val (zfNat n)) (TrcIn P E h s ξ.val (zfNat n)) i (2 ^ k) p ∧
        x ∈ m.c p := by
    refine exists_congr fun p ↦ ?_
    rw [hT.iff p _ hsM hsW _ ξ.property]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h2, h1.2⟩, fun ⟨h1, h2⟩ ↦ ⟨⟨hQ.subset h1.1, h2⟩, h1⟩⟩
  have hpos : (0 : ℝ) < 2 ^ k := by positivity
  constructor
  · filter_upwards [h1] with x hx hxE
    have := hx ((hEv x).mp hxE)
    push_cast at this
    rw [Sampling.dya, div_mul_eq_mul_div, div_le_iff₀ hpos]
    linarith
  · filter_upwards [h2] with x hx hlt
    refine (hEv x).mpr (hx ?_)
    push_cast
    rw [Sampling.dya, div_mul_eq_mul_div, div_lt_iff₀ hpos] at hlt
    linarith

/-- A random subset of the ground `ω₁` in the extension, with the prescribed limiting
probabilities on every event measurable in the subrepresentation. -/
structure IsSample (hQ : IsSubRep m Q) (E : ZFSet.{u}) (𝒰 : Ultrafilter ZFSet.{u})
    (A : m.X → ZFSet.{u}) : Prop where
  /-- The sample belongs to the extension whenever the point is generic. -/
  mem : ∀ x, ∀ hG : IsGeneric P (m.pointFilter x), A x ∈ (M.extend P hG).carrier
  /-- The sample consists of ground countable ordinals. -/
  subset : ∀ x, A x ⊆ aleph1In M.carrier
  /-- Each membership event is measurable. -/
  measurable : ∀ ζ : Idx M.carrier, MeasurableSet {x | ζ.val ∈ A x}
  /-- The limiting probability of a common bound at index `η` gives the chance
  of simultaneous membership, tested against any event on the chosen support. -/
  law : ∀ (t : Finset (Idx M.carrier)) (C : Set m.X), MeasurableSet[hQ.rep.sigma] C →
    Tendsto (fun η ↦ m.μ.real (C ∩ {x | ∀ ζ ∈ t, x ∈ relEvent m E ζ η})) 𝒰
      (𝓝 (m.μ.real (C ∩ {x | ∀ ζ ∈ t, ζ.val ∈ A x})))

open Classical in
/-- **A sample of a limit of relations.** Let the poset provide independent random thresholds. For
every point `x` the extension by the filter of `x` contains a set `A x` of countable ordinals such
that the probability of `t ⊆ A x`, inside an event which is independent of the thresholds, is the
limit along the ultrafilter of the probabilities that all members of `t` are related to `η`. -/
theorem exists_sample (hQ : IsSubRep m Q) (hE : E ∈ M.carrier)
    (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    (hU : IsUniformUltrafilterIn M.carrier U) {𝒰 : Ultrafilter ZFSet.{u}}
    (h𝒰 : ∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V) (hD : IsThreshold m hQ D) :
    ∃ A, IsSample m hQ E 𝒰 A := by
  obtain ⟨h, hh⟩ := exists_isEnum M.carrier
  obtain ⟨T, hT⟩ := exists_isDomSet (m := m) (Q := Q) hE hh.mem hU.mem
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  -- the finite sets and their codes
  have hfin (ξ : Idx M.carrier) (n : ℕ) :
      {ζ : Idx M.carrier | Below h ξ.val (zfNat n) ζ.val}.Finite :=
    (hh.finite_below ξ.property n).preimage Subtype.val_injective.injOn
  let F (ξ : Idx M.carrier) (n : ℕ) : Finset (Idx M.carrier) := (hfin ξ n).toFinset
  have hF (ξ ζ : Idx M.carrier) (n : ℕ) : ζ ∈ F ξ n ↔ Below h ξ.val (zfNat n) ζ.val := by
    simp [F]
  have hcode (σ : Finset (Idx M.carrier)) : ∃ s ∈ M.carrier, s ⊆ aleph1In M.carrier ∧
      ∀ ζ : Idx M.carrier, ζ.val ∈ s ↔ ζ ∈ σ := by
    obtain ⟨s, hs, h⟩ := exists_finSeq_ran (A := aleph1In M.carrier) (σ.image Subtype.val)
      (fun x hx ↦ by
        obtain ⟨ζ, -, rfl⟩ := Finset.mem_image.mp hx
        exact ζ.property)
    refine ⟨ran s, ran_mem (trans (finSeqs_mem_of_mem hWM) hs), fun x hx ↦ ?_, fun ζ ↦ ?_⟩
    · obtain ⟨ζ, -, rfl⟩ := Finset.mem_image.mp ((h x).mp hx)
      exact ζ.property
    · rw [h, Finset.mem_image]
      exact ⟨fun ⟨ζ', h, he⟩ ↦ Subtype.val_injective he ▸ h, fun h ↦ ⟨ζ, h, rfl⟩⟩
  choose code hcM hcW hc using hcode
  let B (ξ : Idx M.carrier) : Set m.X := {x | InSample M.carrier D h T (· ∈ m.pointFilter x) ξ.val}
  let Ev (ξ : Idx M.carrier) (n : ℕ) (σ : Finset (Idx M.carrier)) (k i : ℕ) : Set m.X :=
    {x | ∃ p ∈ m.pointFilter x, ZFSet.pair p (ZFSet.pair (code σ) (ZFSet.pair ξ.val (ZFSet.pair
      (zfNat n) (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))))) ∈ T}
  -- the recursion, in terms of events
  have hstep (ξ : Idx M.carrier) (x : m.X) : x ∈ B ξ ↔ ∃ k i, x ∈ thrEvent m D ξ k i ∧
      ∃ᶠ n in atTop, x ∈ Ev ξ n ((F ξ n).filter (x ∈ B ·)) k i := by
    have hs {n : ℕ} {s : ZFSet.{u}} (hsW : s ⊆ aleph1In M.carrier) :
        (∀ ζ ∈ aleph1In M.carrier, ζ ∈ s ↔ (ζ ∈ ξ.val ∧
          InSample M.carrier D h T (· ∈ m.pointFilter x) ζ) ∧ Below h ξ.val (zfNat n) ζ) ↔
        s = code ((F ξ n).filter (x ∈ B ·)) := by
      have h1 (ζ : ZFSet.{u}) (hζ : ζ ∈ aleph1In M.carrier) :
          ζ ∈ code ((F ξ n).filter (x ∈ B ·)) ↔ (ζ ∈ ξ.val ∧
            InSample M.carrier D h T (· ∈ m.pointFilter x) ζ) ∧ Below h ξ.val (zfNat n) ζ := by
        rw [hc _ ⟨ζ, hζ⟩, Finset.mem_filter, hF]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨⟨h1.1, h2⟩, h1⟩, fun ⟨h1, h2⟩ ↦ ⟨h2, h1.2⟩⟩
      constructor
      · intro h
        ext ζ
        exact ⟨fun hζ ↦ (h1 ζ (hsW hζ)).mpr ((h ζ (hsW hζ)).mp hζ),
          fun hζ ↦ (h ζ (hcW _ hζ)).mpr ((h1 ζ (hcW _ hζ)).mp hζ)⟩
      · rintro rfl
        exact h1
    change InSample M.carrier D h T (· ∈ m.pointFilter x) ξ.val ↔ _
    rw [inSample_iff]
    constructor
    · rintro ⟨a, -, b, -, ⟨p, hp, hpD⟩, H⟩
      obtain ⟨k, i, rfl, rfl⟩ := hD.dyadic p _ a b hpD
      refine ⟨k, i, mem_event_iff.mpr ⟨p, hp, hpD⟩, frequently_atTop'.mpr fun j ↦ ?_⟩
      obtain ⟨n, hn, hjn, s, hsP, hsY, q, hq, hqT⟩ := H _ (zfNat_mem_omega j)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (hs ((mem_powersetIn hWM).mp hsP).2).mp hsY
      exact ⟨n, zfNat_mem_iff.mp hjn, q, hq, hqT⟩
    · rintro ⟨k, i, hx, H⟩
      obtain ⟨p, hp, hpD⟩ := mem_event_iff.mp hx
      refine ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega (2 ^ k), ⟨p, hp, hpD⟩, fun j hj ↦ ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨n, hjn, q, hq, hqT⟩ := frequently_atTop'.mp H j
      exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hjn, _,
        (mem_powersetIn hWM).mpr ⟨hcM _, hcW _⟩, (hs (hcW _)).mpr rfl, q, hq, hqT⟩
  -- measurability
  have hEvm (ξ : Idx M.carrier) (n : ℕ) (σ : Finset (Idx M.carrier)) (k i : ℕ) :
      MeasurableSet[hQ.rep.sigma] (Ev ξ n σ k i) := by
    have he : Ev ξ n σ k i = ⋃ p ∈ {p | p ∈ Q.P ∧ ZFSet.pair p (ZFSet.pair (code σ)
        (ZFSet.pair ξ.val (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat i) (zfNat (2 ^ k)))))) ∈ T},
        m.c p := by
      ext x
      simp only [Ev, Set.mem_ofPred, Set.mem_iUnion, exists_prop]
      refine exists_congr fun p ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨⟨?_, h2⟩, h1.2⟩,
        fun ⟨⟨h1, h2⟩, h3⟩ ↦ ⟨⟨hQ.subset h1, h3⟩, h2⟩⟩
      exact ((hT.iff p _ (hcM σ) (hcW σ) _ ξ.property _ _ _).mp h2).1
    rw [he]
    exact MeasurableSet.biUnion (M.countable.mono fun p hp ↦ trans Q.P_mem hp.1)
      fun p hp ↦ hQ.rep.measurableSet_sigma hp.1
  have hthr (ξ : Idx M.carrier) (k i : ℕ) : MeasurableSet (thrEvent m D ξ k i) :=
    m.measurableSet_event _
  let gen (ξ : Idx M.carrier) : MeasurableSpace m.X :=
    MeasurableSpace.generateFrom (Set.range fun q : ℕ × ℕ ↦ thrEvent m D ξ q.1 q.2)
  have hgen (ξ : Idx M.carrier) : gen ξ ≤ m.measurableSpace :=
    MeasurableSpace.generateFrom_le fun _ ⟨q, hq⟩ ↦ hq ▸ hthr ξ q.1 q.2
  have hpast (ξ : Idx M.carrier) : past m hQ D ξ ≤ m.measurableSpace :=
    sup_le hQ.rep.sigma_le (iSup₂_le fun ζ _ ↦ hgen ζ)
  have hwf : WellFounded fun ζ ξ : Idx M.carrier ↦ ζ.val ∈ ξ.val := InvImage.wf _ ZFSet.mem_wf
  have htr (a b c : Idx M.carrier) (h1 : a.val ∈ b.val) (h2 : b.val ∈ c.val) : a.val ∈ c.val :=
    mem_aleph1In_trans c.property h1 h2
  have hle (ζ ξ : Idx M.carrier) (hζ : ζ.val ∈ ξ.val) :
      past m hQ D ζ ⊔ gen ζ ≤ past m hQ D ξ := by
    refine sup_le (sup_le le_sup_left (iSup₂_le fun ζ' hζ' ↦ ?_)) ?_
    · exact (le_iSup₂_of_le (f := fun (ζ : Idx M.carrier) (_ : ζ.val ∈ ξ.val) ↦ gen ζ) ζ'
        (htr _ _ _ hζ' hζ) le_rfl).trans le_sup_right
    · exact (le_iSup₂_of_le (f := fun (ζ : Idx M.carrier) (_ : ζ.val ∈ ξ.val) ↦ gen ζ) ζ hζ
        le_rfl).trans le_sup_right
  have hBm (ξ : Idx M.carrier) : MeasurableSet[past m hQ D ξ ⊔ gen ξ] (B ξ) := by
    induction ξ using hwf.induction with
    | _ ξ ih =>
    have he : B ξ = ⋃ k, ⋃ i, thrEvent m D ξ k i ∩ ⋂ j, ⋃ n, ⋃ (_ : j < n),
        ⋃ σ ∈ (F ξ n).powerset, Sampling.pat B σ (F ξ n) ∩ Ev ξ n σ k i := by
      ext x
      rw [hstep]
      simp only [Set.mem_iUnion, Set.mem_inter_iff, Set.mem_iInter, exists_prop,
        frequently_atTop']
      refine exists_congr fun k ↦ exists_congr fun i ↦ and_congr_right fun _ ↦
        forall_congr' fun j ↦ exists_congr fun n ↦ and_congr_right fun _ ↦ ?_
      constructor
      · exact fun h ↦ ⟨_, Finset.mem_powerset.mpr (Finset.filter_subset _ _),
          Sampling.mem_pat_filter x _, h⟩
      · rintro ⟨σ, hσ, hx, h⟩
        rwa [← Sampling.eq_filter (Finset.mem_powerset.mp hσ) hx]
    rw [he]
    refine .iUnion fun k ↦ .iUnion fun i ↦ .inter ?_ (.iInter fun j ↦ .iUnion fun n ↦
      .iUnion fun _ ↦ Finset.measurableSet_biUnion _ fun σ _ ↦ .inter ?_ ?_)
    · exact (le_sup_right : gen ξ ≤ _) _ (MeasurableSpace.measurableSet_generateFrom ⟨(k, i), rfl⟩)
    · refine Sampling.measurableSet_pat (fun ζ hζ ↦ ?_) σ
      have hζξ := ((hF ξ ζ n).mp hζ).1
      exact (le_sup_left : past m hQ D ξ ≤ _) _ (hle ζ ξ hζξ _ (ih ζ hζξ))
    · exact ((le_sup_left : hQ.rep.sigma ≤ past m hQ D ξ).trans le_sup_left) _ (hEvm ξ n σ k i)
  have hBm0 (ξ : Idx M.carrier) : MeasurableSet (B ξ) := sup_le (hpast ξ) (hgen ξ) _ (hBm ξ)
  -- the densities, and the comparison of the densities in the model
  have hem (ζ : Idx M.carrier) (η : ZFSet.{u}) : MeasurableSet (relEvent m E ζ η) :=
    m.measurableSet_event _
  obtain ⟨f, hf, hlim⟩ := Sampling.exists_patternDensity (μ := m.μ) hQ.rep.sigma_le 𝒰 hem
  have hdom (ξ : Idx M.carrier) (n : ℕ) (σ : Finset (Idx M.carrier)) (hσ : σ ⊆ F ξ n) (k i : ℕ) :=
    ae_compare m hQ hE hr hU h𝒰 hh.mem hT hf hlim (fun ζ ↦ hF ξ ζ n) (hcM σ) (hcW σ)
      (fun ζ ↦ hc σ ζ) k i
  have hdom' (ξ : Idx M.carrier) : ∀ᵐ x ∂m.μ, ∀ n, ∀ σ ∈ (F ξ n).powerset, ∀ k i,
      (x ∈ Ev ξ n σ k i →
        Sampling.dya k i * f σ (F ξ n) x ≤ f (insert ξ σ) (insert ξ (F ξ n)) x) ∧
      (Sampling.dya k i * f σ (F ξ n) x < f (insert ξ σ) (insert ξ (F ξ n)) x →
        x ∈ Ev ξ n σ k i) := by
    refine ae_all_iff.mpr fun n ↦ (ae_ball_iff (Finset.countable_toSet _)).mpr fun σ hσ ↦
      ae_all_iff.mpr fun k ↦ ae_all_iff.mpr fun i ↦ ?_
    obtain ⟨h1, h2⟩ := hdom ξ n σ (Finset.mem_powerset.mp hσ) k i
    filter_upwards [h1, h2] with x h1 h2 using ⟨h1, h2⟩
  have hlaw (t : Finset (Idx M.carrier)) : Sampling.Law m.μ hQ.rep.sigma B f t := by
    refine law_of_relation (r := fun ζ ξ : Idx M.carrier ↦ ζ.val ∈ ξ.val) (F := F)
      (mp := past m hQ D) (d := thrEvent m D) (fun a b ↦ ?_) htr hwf hQ.rep.sigma_le hf
      (fun ξ n n' hn ζ hζ ↦ ?_) (fun ξ ζ ↦ ?_) (fun _ ↦ le_sup_left) hpast hD.scale
      (fun ξ ζ hζ ↦ hle ζ ξ hζ _ (hBm ζ)) hBm0 (fun ξ ↦ ?_) (fun ξ ↦ ?_) t
    · have := ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem a.property)
        (isOrdinal_aleph1In.mem b.property)
      exact this.imp_right (Or.imp_left Subtype.ext)
    · rw [hF] at hζ ⊢
      obtain ⟨h1, k, hk, h2⟩ := hζ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hk
        (zfNat_mem_omega n))
      exact ⟨h1, _, zfNat_mem_iff.mpr
        ((zfNat_mem_iff.mp hk).trans_le hn), h2⟩
    · simp only [hF]
      constructor
      · intro hζ
        obtain ⟨k, hk, h1⟩ := hh.exists_index _ ξ.property _ hζ
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact ⟨k + 1, hζ, _, zfNat_mem_iff.mpr k.lt_succ_self, h1⟩
      · exact fun ⟨_, h1, _⟩ ↦ h1
    · filter_upwards [hdom' ξ] with x hx k i hxd H
      exact (hstep ξ x).mpr ⟨k, i, hxd, H.mono fun n hn ↦ (hx n _ (Finset.mem_powerset.mpr
        (Finset.filter_subset _ _)) k i).2 hn⟩
    · filter_upwards [hdom' ξ] with x hx hxB
      obtain ⟨k, i, hxd, H⟩ := (hstep ξ x).mp hxB
      exact ⟨k, i, hxd, H.mono fun n hn ↦ (hx n _ (Finset.mem_powerset.mpr
        (Finset.filter_subset _ _)) k i).1 hn⟩
  have hAB (ζ : Idx M.carrier) (x : m.X) : ζ.val ∈ ZFSet.sep (InSample M.carrier D h T
      (· ∈ m.pointFilter x)) (aleph1In M.carrier) ↔ x ∈ B ζ :=
    ZFSet.mem_sep.trans (and_iff_right ζ.property)
  refine ⟨fun x ↦ ZFSet.sep (InSample M.carrier D h T (· ∈ m.pointFilter x)) (aleph1In M.carrier),
    fun x hG ↦ sample_mem hG hD.mem hh.mem hT.mem, fun x ↦ ZFSet.sep_subset, fun ζ ↦ ?_,
    fun t C hC ↦ ?_⟩
  · simp only [hAB]
    exact hBm0 ζ
  · have h1 := hlaw t t subset_rfl C hC
    have h2 := hlim t t C hC
    rw [← h1] at h2
    have h3 (B : Idx M.carrier → Set m.X) : Sampling.pat B t t = {x | ∀ ζ ∈ t, x ∈ B ζ} := by
      ext x
      exact forall₂_congr fun ζ hζ ↦ iff_true_right hζ
    simp only [h3] at h2
    simpa only [hAB] using h2

end Step

end TopologyByExample.Forcing
