import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_14
import Engelking.Ch3.S3_9.I3_9_5
import Engelking.Ch3.S3_10.I3_10_13

open Set Topology Filter

namespace Engelking

universe u

/-! ## Helpers: accumulation points and countable compactness -/

open Classical in
/-- A chosen accumulation point of `A` in `Z`, or a fixed default point when none exists. -/
private noncomputable def accChoice {Z : Type} [TopologicalSpace Z] (z₀ : Z) (A : Set Z) : Z :=
  if h : ∃ p, AccPt p (𝓟 A) then h.choose else z₀

private theorem accChoice_spec {Z : Type} [TopologicalSpace Z] (z₀ : Z) {A : Set Z}
    (hex : ∃ p, AccPt p (𝓟 A)) : AccPt (accChoice z₀ A) (𝓟 A) := by
  unfold accChoice
  simp only [hex, ↓reduceDIte]
  exact hex.choose_spec

private theorem exists_accPt_of_infinite {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    {A : Set Z} (hA : A.Infinite) : ∃ p, AccPt p (𝓟 A) := by
  obtain ⟨a, -, ha⟩ :=
    (isCompact_univ (X := Z)).isCountablyCompact.exists_accPt_of_infinite (B := A) (subset_univ A) hA
  exact ⟨a, ha⟩

/-- A set of points of `Z` in which every countable infinite subset has an accumulation point
inside the set is countably compact (as a subspace). -/
private theorem isCountablyCompactSpace_of_countable_accPt {Z : Type} [TopologicalSpace Z]
    [T2Space Z] {S : Set Z}
    (h : ∀ B ⊆ S, B.Countable → B.Infinite → ∃ a ∈ S, AccPt a (𝓟 B)) :
    IsCountablyCompactSpace ↥S := by
  have hS : IsCountablyCompact S := by
    rw [isCountablyCompact_iff_infinite_subset_has_accPt]
    intro B hBS hBi
    obtain ⟨t, htB, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hBi
    obtain ⟨a, haS, ha⟩ := h t (htB.trans hBS) htc hti
    exact ⟨a, haS, ha.mono (principal_mono.2 htB)⟩
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ⟨?_⟩⟩
  refine Topology.IsInducing.subtypeVal.isCountablyCompact_iff.2 ?_
  have himg : (Subtype.val '' (univ : Set ↥S)) = S := by simp
  rw [himg]
  exact hS

private theorem isTychonoff_of_subset {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] (S : Set Z) : IsTychonoff ↥S := by
  rw [isTychonoff_iff_t35Space]
  infer_instance

/-- Countable compactness is preserved by homeomorphisms. -/
private theorem isCountablyCompactSpace_of_homeomorph {A B : Type} [TopologicalSpace A]
    [TopologicalSpace B] (e : A ≃ₜ B) (h : IsCountablyCompactSpace A) :
    IsCountablyCompactSpace B := by
  obtain ⟨hT2, hcc⟩ := isCountablyCompactSpace_iff.1 h
  refine isCountablyCompactSpace_iff.2 ⟨e.symm.isEmbedding.t2Space, ⟨?_⟩⟩
  rw [e.symm.isInducing.isCountablyCompact_iff, Set.image_univ_of_surjective e.symm.surjective]
  exact hcc.isCountablyCompact_univ

/-! ## The transfinite construction -/

section Construction

open Cardinal Ordinal

/-- One step of the construction: adjoin to `U` and to the accumulation points of its countable
infinite subsets (chosen by `F`). -/
private noncomputable def stepSetP {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (U : Set Z) : Set Z :=
  E ∪ U ∪ F '' {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}

/-- The transfinite sequence `X_α`, defined by well-founded recursion on the ordinals. -/
private noncomputable def chainSet {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z) :
    Ordinal.{0} → Set Z :=
  wellFounded_lt.fix fun α ih =>
    stepSetP E F (⋃ γ : α.ToType, ih (ToType.toOrd γ).1 (ToType.toOrd γ).2)

private theorem chainSet_eq {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (α : Ordinal.{0}) :
    chainSet E F α = stepSetP E F (⋃ γ : α.ToType, chainSet E F (ToType.toOrd γ).1) :=
  wellFounded_lt.fix_eq _ _

/-- The union of the `X_γ` for `γ < α`. -/
private noncomputable def belowSet {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (α : Ordinal.{0}) : Set Z :=
  ⋃ γ : α.ToType, chainSet E F (ToType.toOrd γ).1

private theorem chainSet_sub_belowSet {Z : Type} [TopologicalSpace Z] (E : Set Z)
    (F : Set Z → Z) {γ α : Ordinal.{0}} (h : γ < α) :
    chainSet E F γ ⊆ belowSet E F α := by
  intro x hx
  refine mem_iUnion.2 ⟨ToType.mk ⟨γ, h⟩, ?_⟩
  simpa using hx

private theorem subset_chainSet_zero {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z) :
    E ⊆ chainSet E F 0 := by
  rw [chainSet_eq]
  exact fun x hx => Or.inl (Or.inl hx)

private theorem card_stepSetP_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    {U : Set Z} (hE : Cardinal.mk E ≤ Cardinal.continuum) (hU : Cardinal.mk U ≤ Cardinal.continuum) :
    Cardinal.mk (stepSetP E F U) ≤ Cardinal.continuum := by
  -- The countable infinite subsets of `U` are ranges of maps `ℕ → U`.
  have hcount : Cardinal.mk {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite} ≤ Cardinal.continuum := by
    let φ : (ℕ → U) → Set Z := fun s => range (fun n => ((s n : U) : Z))
    have hsub : {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite} ⊆ range φ := by
      rintro A ⟨hAU, hAc, hAi⟩
      obtain ⟨f, hf⟩ := hAc.exists_eq_range hAi.nonempty
      have hfU : ∀ n, f n ∈ U := fun n => hAU (by rw [hf]; exact mem_range_self n)
      refine ⟨fun n => ⟨f n, hfU n⟩, ?_⟩
      show range (fun n => f n) = A
      rw [hf]
    have hpow : Cardinal.mk (ℕ → U) = Cardinal.mk U ^ Cardinal.aleph0 := by
      rw [mk_arrow]
      simp
    calc Cardinal.mk {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}
        ≤ Cardinal.mk (range φ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.mk (ℕ → U) := Cardinal.mk_range_le
      _ = Cardinal.mk U ^ Cardinal.aleph0 := hpow
      _ ≤ Cardinal.continuum ^ Cardinal.aleph0 := power_le_power_right hU
      _ = Cardinal.continuum := continuum_power_aleph0
  calc Cardinal.mk (stepSetP E F U)
      ≤ Cardinal.mk ((E ∪ U : Set Z)) + Cardinal.mk (F '' {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}) :=
        Cardinal.mk_union_le _ _
    _ ≤ (Cardinal.mk E + Cardinal.mk U) + Cardinal.continuum :=
        add_le_add (Cardinal.mk_union_le E U) (le_trans Cardinal.mk_image_le hcount)
    _ ≤ (Cardinal.continuum + Cardinal.continuum) + Cardinal.continuum :=
        add_le_add (add_le_add hE hU) le_rfl
    _ = Cardinal.continuum := by
        rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
          Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

private theorem card_belowSet_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    {β : Ordinal.{0}} (hβ : Cardinal.mk (ToType β) ≤ Cardinal.continuum)
    (ih : ∀ γ < β, Cardinal.mk (chainSet E F γ) ≤ Cardinal.continuum) :
    Cardinal.mk (belowSet E F β) ≤ Cardinal.continuum := by
  unfold belowSet
  calc Cardinal.mk (⋃ γ : β.ToType, chainSet E F (ToType.toOrd γ).1)
      ≤ Cardinal.mk (ToType β) * ⨆ i : ToType β, Cardinal.mk (chainSet E F (ToType.toOrd i).1) :=
        Cardinal.mk_iUnion_le _
    _ ≤ Cardinal.continuum * Cardinal.continuum :=
        mul_le_mul' hβ (ciSup_le' fun i => ih _ (ToType.toOrd i).2)
    _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

private theorem card_chainSet_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (hE : Cardinal.mk E ≤ Cardinal.continuum) :
    ∀ α : Ordinal.{0}, α < ω_ 1 → Cardinal.mk (chainSet E F α) ≤ Cardinal.continuum := by
  intro α
  induction α using WellFoundedLT.induction with
  | _ β ih =>
    intro hβ
    have hTy : Cardinal.mk (ToType β) ≤ Cardinal.continuum := by
      have := countable_toType_of_lt_omega_one hβ
      exact le_trans Cardinal.mk_le_aleph0 Cardinal.aleph0_le_continuum
    rw [chainSet_eq]
    exact card_stepSetP_le E F hE
      (card_belowSet_le E F hTy (fun γ hγ => ih γ hγ (lt_trans hγ hβ)))

/-- The main existence statement: there is a set `X ⊇ E` of cardinality at most `𝔠` such that
every countable infinite subset of `X` has an accumulation point in `X`. -/
private theorem exists_good_set {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    (E : Set Z) (hE : Cardinal.mk E ≤ Cardinal.continuum) (z₀ : Z) :
    ∃ X : Set Z, E ⊆ X ∧ Cardinal.mk X ≤ Cardinal.continuum ∧
      ∀ B ⊆ X, B.Countable → B.Infinite → ∃ a ∈ X, AccPt a (𝓟 B) := by
  have hlim : Order.IsSuccLimit (ω_ 1 : Ordinal.{0}) := by
    rw [← ord_aleph]
    exact isSuccLimit_ord (aleph0_le_aleph 1)
  have hpos : (0 : Ordinal.{0}) < ω_ 1 := hlim.bot_lt
  have hTy1 : Cardinal.mk (ToType (ω_ 1 : Ordinal.{0})) ≤ Cardinal.continuum := by
    rw [mk_toType, ← ord_aleph, card_ord]
    exact aleph_one_le_continuum
  refine ⟨belowSet E (accChoice z₀) (ω_ 1), ?_, ?_, ?_⟩
  · exact fun x hx => chainSet_sub_belowSet E _ hpos (subset_chainSet_zero E _ hx)
  · exact card_belowSet_le E _ hTy1 (fun γ hγ => card_chainSet_le E _ hE γ hγ)
  · intro B hBX hBc hBi
    have hmem : ∀ a ∈ B, ∃ γ : Ordinal.{0}, γ < ω_ 1 ∧ a ∈ chainSet E (accChoice z₀) γ := by
      intro a ha
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hBX ha)
      exact ⟨(ToType.toOrd j).1, (ToType.toOrd j).2, hj⟩
    choose! g hg1 hg2 using hmem
    have : Countable B := hBc.to_subtype
    have hf : ∀ a : B, Order.succ (g a.1) < ω_ 1 :=
      fun a => hlim.succ_lt (hg1 a.1 a.2)
    obtain ⟨β, hβlt, hβ⟩ : ∃ β : Ordinal.{0}, β < ω_ 1 ∧ ∀ a ∈ B, g a < β := by
      refine ⟨⨆ a : B, Order.succ (g a.1), Ordinal.iSup_lt_omega_one hf, ?_⟩
      intro a ha
      refine lt_of_lt_of_le (Order.lt_succ (g a)) ?_
      exact le_ciSup (Ordinal.bddAbove_of_small) (⟨a, ha⟩ : B)
    have hBsub : B ⊆ belowSet E (accChoice z₀) β := fun a ha =>
      chainSet_sub_belowSet E _ (hβ a ha) (hg2 a ha)
    have hmemF : accChoice z₀ B ∈ chainSet E (accChoice z₀) β := by
      rw [chainSet_eq]
      exact Or.inr (mem_image_of_mem _ ⟨hBsub, hBc, hBi⟩)
    exact ⟨accChoice z₀ B, chainSet_sub_belowSet E _ hβlt hmemF,
      accChoice_spec z₀ (exists_accPt_of_infinite hBi)⟩

end Construction

/-! ## Isolated natural points of `βℕ` -/

/-- The natural points of `βℕ` are isolated. The proof uses the continuous extension of the
indicator function of `{n}`: its preimage of `true` is an open set separating `c n` from the other
natural points, and `βℕ` is the union of `{c n}` with the closure of the other natural points. -/
private theorem isOpen_singleton_stoneCechUnit (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  classical
  let g : ℕ → Bool := fun m => decide (m = n)
  have hg : Continuous g := continuous_of_discreteTopology
  let G : StoneCech ℕ → Bool := stoneCechExtend hg
  have hG : Continuous G := continuous_stoneCechExtend hg
  have hGc : ∀ m, G (stoneCechUnit m) = decide (m = n) :=
    fun m => stoneCechExtend_stoneCechUnit hg m
  let D : Set (StoneCech ℕ) := stoneCechUnit '' {m | m ≠ n}
  have hV : IsOpen (G ⁻¹' {true}) := hG.isOpen_preimage _ (isOpen_discrete _)
  have hVD : Disjoint (G ⁻¹' {true}) D := by
    refine Set.disjoint_left.2 fun p hp hq => ?_
    obtain ⟨m, hm, rfl⟩ := hq
    have h1 : G (stoneCechUnit m) = true := hp
    rw [hGc] at h1
    exact hm (of_decide_eq_true h1)
  have hcl : Disjoint (G ⁻¹' {true}) (closure D) := hVD.closure_right hV
  have hcover : (univ : Set (StoneCech ℕ)) ⊆ {stoneCechUnit n} ∪ closure D := by
    have hdense : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) = Set.univ :=
      denseRange_stoneCechUnit.closure_range
    rw [← hdense]
    refine closure_minimal ?_ (isClosed_singleton.union isClosed_closure)
    rintro _ ⟨m, rfl⟩
    by_cases hm : m = n
    · exact Or.inl (by rw [hm]; exact Set.mem_singleton _)
    · exact Or.inr (subset_closure (show stoneCechUnit m ∈ D from ⟨m, hm, rfl⟩))
  have heq : ({stoneCechUnit n} : Set (StoneCech ℕ)) = (closure D)ᶜ := by
    ext x
    constructor
    · rintro rfl hx
      have hxV : stoneCechUnit n ∈ G ⁻¹' {true} := by
        show G (stoneCechUnit n) ∈ ({true} : Set Bool)
        simp [hGc]
      exact Set.disjoint_left.1 hcl hxV hx
    · intro hx
      rcases hcover (mem_univ x) with h | h
      · exact h
      · exact absurd h hx
  rw [heq]
  exact isClosed_closure.isOpen_compl

/-! ## Non-countable-compactness of the product -/

/-- If `X ∩ Y` is the range of an injective sequence of isolated points, then `X × Y` is not
countably compact: the diagonal copy of that sequence is an infinite closed discrete subset. -/
private theorem not_isCountablyCompactSpace_prod {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (c : ℕ → Z) (hc : Function.Injective c) (hiso : ∀ n, IsOpen ({c n} : Set Z))
    {X Y : Set Z} (hXY : X ∩ Y = range c) :
    ¬ IsCountablyCompactSpace (↥X × ↥Y) := by
  intro hK
  have hmem : ∀ n, c n ∈ X ∩ Y := fun n => by rw [hXY]; exact mem_range_self n
  let p : ℕ → ↥X × ↥Y := fun n => (⟨c n, (hmem n).1⟩, ⟨c n, (hmem n).2⟩)
  have hp : Function.Injective p := fun m n h =>
    hc (congrArg (fun q : ↥X × ↥Y => (q.1 : Z)) h)
  have hinf : (range p).Infinite := Set.infinite_range_of_injective hp
  have hK' : IsCountablyCompact (univ : Set (↥X × ↥Y)) :=
    (isCountablyCompactSpace_iff.1 hK).2.isCountablyCompact_univ
  obtain ⟨a, -, ha⟩ :=
    isCountablyCompact_iff_infinite_subset_has_accPt.1 hK' (range p) (subset_univ _) hinf
  rw [accPt_iff_nhds] at ha
  obtain ⟨a1, a2⟩ := a
  have hcont1 : Continuous (fun q : ↥X × ↥Y => (q.1 : Z)) :=
    continuous_subtype_val.comp continuous_fst
  have hcont2 : Continuous (fun q : ↥X × ↥Y => (q.2 : Z)) :=
    continuous_subtype_val.comp continuous_snd
  rcases eq_or_ne (a1 : Z) (a2 : Z) with heq | hne
  · -- Both coordinates of the accumulation point are the same natural point `c n₀`.
    have hz : (a1 : Z) ∈ range c := by
      rw [← hXY]
      exact ⟨a1.2, heq ▸ a2.2⟩
    obtain ⟨n₀, hn₀⟩ := hz
    have hW : IsOpen ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' {c n₀} ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' {c n₀}) :=
      ((hiso n₀).preimage hcont1).inter ((hiso n₀).preimage hcont2)
    have haW : (a1, a2) ∈ ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' {c n₀} ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' {c n₀}) := by
      refine ⟨?_, ?_⟩
      · show (a1 : Z) ∈ ({c n₀} : Set Z)
        rw [mem_singleton_iff]
        exact hn₀.symm
      · show (a2 : Z) ∈ ({c n₀} : Set Z)
        rw [mem_singleton_iff, ← heq]
        exact hn₀.symm
    obtain ⟨y, ⟨hyW, n, rfl⟩, hyne⟩ := ha _ (hW.mem_nhds haW)
    have hc1 : c n = c n₀ := hyW.1
    have hnn : n = n₀ := hc hc1
    apply hyne
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
    · show c n = (a1 : Z)
      rw [hnn, hn₀]
    · show c n = (a2 : Z)
      rw [hnn, hn₀]
      exact heq
  · -- The two coordinates differ: separate them by disjoint open sets.
    obtain ⟨u, v, hu, hv, hau, hav, huv⟩ := t2_separation hne
    have hW : IsOpen ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' u ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' v) :=
      (hu.preimage hcont1).inter (hv.preimage hcont2)
    obtain ⟨y, ⟨⟨hyu, hyv⟩, n, rfl⟩, -⟩ := ha _ (hW.mem_nhds ⟨hau, hav⟩)
    exact Set.disjoint_left.1 huv hyu hyv

/-! ## The pair `X`, `Y` in `βℕ` -/

/-- The pair of the construction: `X` has cardinality at most `𝔠` and every countable infinite
subset of `X` or of `Y` has an accumulation point in that set. -/
private theorem exists_pair (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧ X ∩ Y = range (betaCompactification ℕ hN).c ∧
      Cardinal.mk ↥X ≤ Cardinal.continuum ∧
      (∀ B ⊆ X, B.Countable → B.Infinite → ∃ a ∈ X, AccPt a (𝓟 B)) ∧
      (∀ B ⊆ Y, B.Countable → B.Infinite → ∃ a ∈ Y, AccPt a (𝓟 B)) := by
  have hE : Cardinal.mk (range (betaCompactification ℕ hN).c) ≤ Cardinal.continuum :=
    le_trans Cardinal.mk_range_le (by rw [Cardinal.mk_nat]; exact Cardinal.aleph0_le_continuum)
  obtain ⟨X, hEX, hXcard, hXacc⟩ :=
    exists_good_set (range (betaCompactification ℕ hN).c) hE ((betaCompactification ℕ hN).c 0)
  refine ⟨X, range (betaCompactification ℕ hN).c ∪ Xᶜ, ?_, ?_, hXcard, hXacc, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ X
    · exact Or.inl hx
    · exact Or.inr (Or.inr hx)
  · ext x
    constructor
    · rintro ⟨hx, hxY⟩
      rcases hxY with h | h
      · exact h
      · exact absurd hx h
    · intro h
      exact ⟨hEX h, Or.inl h⟩
  · intro B hBY hBc hBi
    have hcl : (closure B).Infinite := Set.Infinite.mono subset_closure hBi
    have hcard := mk_of_isClosed_infinite_betaCompactification hN isClosed_closure hcl
    obtain ⟨q, hqcl, hqnot⟩ : ∃ q ∈ closure B, q ∉ X ∪ B := by
      by_contra hcon
      push Not at hcon
      have hsub : closure B ⊆ X ∪ B := hcon
      have h1 : Cardinal.mk ↥(closure B) ≤ Cardinal.mk ↥(X ∪ B) :=
        Cardinal.mk_le_mk_of_subset hsub
      have h2 : Cardinal.mk ↥(X ∪ B) ≤ Cardinal.continuum :=
        calc Cardinal.mk ↥(X ∪ B) ≤ Cardinal.mk ↥X + Cardinal.mk ↥B := Cardinal.mk_union_le _ _
          _ ≤ Cardinal.continuum + Cardinal.continuum :=
              add_le_add hXcard (hBc.le_aleph0.trans Cardinal.aleph0_le_continuum)
          _ = Cardinal.continuum := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
      rw [hcard] at h1
      exact absurd (h1.trans h2) (not_le.2 (Cardinal.cantor _))
    have hqX : q ∉ X := fun h => hqnot (Or.inl h)
    have hqB : q ∉ B := fun h => hqnot (Or.inr h)
    refine ⟨q, Or.inr hqX, accPt_iff_nhds.2 fun U hU => ?_⟩
    obtain ⟨y, hyU, hyB⟩ := mem_closure_iff_nhds.1 hqcl U hU
    exact ⟨y, ⟨hyU, hyB⟩, fun h => hqB (h ▸ hyB)⟩

/-- Passing a countable-compactness statement across a homeomorphism of the product factors. -/
private theorem not_kSpace_pair {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (hA : IsCountablyCompactSpace A) (hB : IsCountablyCompactSpace B)
    (hAB : ¬ IsCountablyCompactSpace (A × B)) :
    ¬ IsKSpace A ∧ ¬ IsKSpace B := by
  constructor
  · intro hk
    exact hAB (isCountablyCompactSpace_of_homeomorph (Homeomorph.prodComm B A)
      (isCountablyCompactSpace_prod hB hA hk))
  · intro hk
    exact hAB (isCountablyCompactSpace_prod hA hB hk)

/-! ## The statements -/

/-- Engelking 3.10.19. For the Čech–Stone compactification `βℕ` of the discrete space `ℕ`, there are
subsets `X`, `Y` of `βℕ` with `X ∪ Y = βℕ` and `X ∩ Y = ℕ` (the image of `ℕ` under the embedding), such that
`X` and `Y` are countably compact Tychonoff spaces, while their Cartesian product is not countably compact.
The book builds `X` and `Y` by a transfinite recursion; here only the existence of such a pair is stated. -/
theorem exists_countablyCompact_tychonoff_pair_prod_not_countablyCompact (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsCountablyCompactSpace (↥X × ↥Y) := by
  obtain ⟨X, Y, hu, hi, -, hX, hY⟩ := exists_pair hN
  exact ⟨X, Y, hu, hi,
    ⟨isTychonoff_of_subset X, isCountablyCompactSpace_of_countable_accPt hX⟩,
    ⟨isTychonoff_of_subset Y, isCountablyCompactSpace_of_countable_accPt hY⟩,
    @not_isCountablyCompactSpace_prod (betaCompactification ℕ hN).Y _ (betaCompactification ℕ hN).t2
      (betaCompactification ℕ hN).c (betaCompactification ℕ hN).isEmbedding.injective
      (fun n => isOpen_singleton_stoneCechUnit n) _ _ hi⟩

/-- Engelking 3.10.19 (remark in the proof). In the same pair, `X` has cardinality at most the continuum.
This is the cardinality estimate used in the book's construction. -/
theorem exists_countablyCompact_tychonoff_pair_card_le_continuum (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      Cardinal.mk ↥X ≤ Cardinal.continuum := by
  obtain ⟨X, Y, hu, hi, hcard, hX, hY⟩ := exists_pair hN
  exact ⟨X, Y, hu, hi,
    ⟨isTychonoff_of_subset X, isCountablyCompactSpace_of_countable_accPt hX⟩,
    ⟨isTychonoff_of_subset Y, isCountablyCompactSpace_of_countable_accPt hY⟩, hcard⟩

/-- Engelking 3.10.19 (remark at the end of the proof). In the same pair, neither `X` nor `Y` is a
k-space, and neither is Čech-complete. -/
theorem exists_countablyCompact_tychonoff_pair_not_kSpace_not_cechComplete (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsKSpace ↥X ∧ ¬ IsKSpace ↥Y ∧
      ¬ IsCechComplete ↥X ∧ ¬ IsCechComplete ↥Y := by
  obtain ⟨X, Y, hu, hi, -, hX, hY⟩ := exists_pair hN
  have hXc := isCountablyCompactSpace_of_countable_accPt hX
  have hYc := isCountablyCompactSpace_of_countable_accPt hY
  have hnp := @not_isCountablyCompactSpace_prod (betaCompactification ℕ hN).Y _ (betaCompactification ℕ hN).t2
    (betaCompactification ℕ hN).c (betaCompactification ℕ hN).isEmbedding.injective
    (fun n => isOpen_singleton_stoneCechUnit n) _ _ hi
  obtain ⟨hkX, hkY⟩ := not_kSpace_pair hXc hYc hnp
  exact ⟨X, Y, hu, hi, ⟨isTychonoff_of_subset X, hXc⟩, ⟨isTychonoff_of_subset Y, hYc⟩,
    hkX, hkY, fun h => hkX (isKSpace_of_isCechComplete h),
    fun h => hkY (isKSpace_of_isCechComplete h)⟩

end Engelking
