/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SpreadLindelofPFA

/-!
# Spread of function spaces and finite powers

Let `X` be a completely regular Hausdorff space for which the space of continuous functions from `X`
to the unit interval, with the topology of pointwise convergence, has countable spread. We show
under the Proper Forcing Axiom that all finite powers of `X` are hereditarily Lindelöf. The axiom is
used only through Todorčević's theorem that regular spaces of countable spread are then hereditarily
Lindelöf. We also show in ZFC that the countable power of `C_p(X)` is hereditarily separable if all
finite powers of `X` are hereditarily Lindelöf, which is a theorem of Velichko and Zenor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SpreadPowers

open TopologyByExample.SetTheory

variable {X : Type} [TopologicalSpace X]

/-- A property of the space of continuous functions into the unit interval which follows from
countable spread: families of functions which are isolated from each other by open sets are
countable. -/
def FunSpread (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type) (f : ι → X → ℝ) (O : ι → Set (X → ℝ)), (∀ i, Continuous (f i)) →
    (∀ i x, f i x ∈ Icc (0 : ℝ) 1) → (∀ i, IsOpen (O i)) → (∀ i j, f j ∈ O i ↔ i = j) → Countable ι

theorem FunSpread.of_countableSpread [CountableSpread {f : X → Icc (0 : ℝ) 1 // Continuous f}] :
    FunSpread X := fun ι f O hf h01 hO h ↦ by
  let g (i : ι) : {f : X → Icc (0 : ℝ) 1 // Continuous f} :=
    ⟨fun x ↦ ⟨f i x, h01 i x⟩, (hf i).subtype_mk _⟩
  have hc : Continuous fun (g : {f : X → Icc (0 : ℝ) 1 // Continuous f}) x ↦ (g.val x : ℝ) :=
    continuous_pi fun x ↦ continuous_subtypeVal.comp
      ((continuous_apply x).comp continuous_subtypeVal)
  exact CountableSpread.countable_index g (fun i ↦ (fun g x ↦ (g.val x : ℝ)) ⁻¹' O i)
    (fun i ↦ (hO i).preimage hc) h

theorem FunSpread.of_countableSpread_cp [CountableSpread {f : X → ℝ // Continuous f}] :
    FunSpread X := fun _ f O hf _ hO h ↦
  CountableSpread.countable_index (fun i ↦ (⟨f i, hf i⟩ : {f : X → ℝ // Continuous f}))
    (fun i ↦ Subtype.val ⁻¹' O i) (fun i ↦ (hO i).preimage continuous_subtypeVal) h

private theorem exists_bump [T35Space X] {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ z, f z ∈ Icc (0 : ℝ) 1) ∧ f x = 1 ∧ ∀ z ∉ U, f z = 0 := by
  obtain ⟨g, hg, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x U hU hx
  refine ⟨fun z ↦ 1 - (g z : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg), fun z ↦ ?_,
    by simp [h0], fun z hz ↦ ?_⟩
  · exact ⟨by linarith [(g z).property.2], by linarith [(g z).property.1]⟩
  · have h2 : g z = 1 := h1 hz
    simp [h2]

/-- The complement of the diagonal has countable spread. -/
private theorem spread_offDiagonal [T35Space X] (h : FunSpread X) :
    CountableSpread {p : X × X // p.1 ≠ p.2} := by
  constructor
  intro s hs
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
  have h1 (p : s) : ∃ f : X → ℝ, ∃ U V : Set X, (Continuous f ∧ ∀ z, f z ∈ Icc (0 : ℝ) 1) ∧
      (f p.val.val.1 = 1 ∧ f p.val.val.2 = 0) ∧ (∀ z, 1 / 2 < f z → z ∈ U) ∧
      (∀ z, f z < 1 / 2 → z ∈ V) ∧ ∀ q : s, q.val.val.1 ∈ U → q.val.val.2 ∈ V → q = p := by
    obtain ⟨W, hW, hWs⟩ := hs p.val p.property
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    have hp : p.val.val ∈ W' := by
      have : p.val ∈ Subtype.val ⁻¹' W' ∩ s := hWs ▸ mem_singleton _
      exact this.1
    obtain ⟨U₁, V₁, hU₁, hV₁, hxU, hyV, hUV⟩ := isOpen_prod_iff.1 hW' _ _ hp
    obtain ⟨U₂, V₂, hU₂, hV₂, hxU₂, hyV₂, hd⟩ := t2_separation p.val.property
    obtain ⟨u, hu, hu01, hu1, hu0⟩ := exists_bump (hU₁.inter hU₂) ⟨hxU, hxU₂⟩
    obtain ⟨v, hv, hv01, hv1, hv0⟩ := exists_bump (hV₁.inter hV₂) ⟨hyV, hyV₂⟩
    have hvx : v p.val.val.1 = 0 := hv0 _ fun h ↦ disjoint_left.1 hd hxU₂ h.2
    have huy : u p.val.val.2 = 0 := hu0 _ fun h ↦ disjoint_left.1 hd h.2 hyV₂
    refine ⟨fun z ↦ (1 + u z - v z) / 2, U₁ ∩ U₂, V₁ ∩ V₂, ⟨by fun_prop, fun z ↦ ?_⟩,
      ⟨by simp only [hu1, hvx]; norm_num,
      by simp only [hv1, huy]; norm_num⟩, fun z hz ↦ ?_, fun z hz ↦ ?_,
      fun q hq hq' ↦ ?_⟩
    · have h2 := hu01 z
      have h3 := hv01 z
      exact ⟨by linarith [h2.1, h3.2], by linarith [h2.2, h3.1]⟩
    · by_contra h2
      have h3 := hu0 z h2
      linarith [(hv01 z).1]
    · by_contra h2
      have h3 := hv0 z h2
      linarith [(hu01 z).1]
    · have h2 : q.val ∈ Subtype.val ⁻¹' W' ∩ s := ⟨hUV ⟨hq.1, hq'.1⟩, q.property⟩
      rw [hWs] at h2
      exact Subtype.ext h2
  choose f U V hf hfp hU hV hq using h1
  refine countable_coe_iff.1 (h s f (fun p ↦ {g | 1 / 2 < g p.val.val.1 ∧ g p.val.val.2 < 1 / 2})
    (fun p ↦ (hf p).1) (fun p ↦ (hf p).2) (fun p ↦ ?_) fun p q ↦ ⟨fun hpq ↦ ?_, ?_⟩)
  · exact (isOpen_lt continuous_const (continuous_apply _)).inter
      (isOpen_lt (continuous_apply _) continuous_const)
  · exact hq q p (hU q _ hpq.1) (hV q _ hpq.2)
  · rintro rfl
    change 1 / 2 < f p _ ∧ f p _ < 1 / 2
    rw [(hfp p).1, (hfp p).2]
    norm_num

/-- Under the Proper Forcing Axiom, countably many functions separate the points of `X`. -/
private theorem exists_separating [T35Space X] (hPFA : PFA) (h : FunSpread X) :
    ∃ Φ : Set (X → ℝ), Φ.Countable ∧ Φ.Nonempty ∧
      (∀ f ∈ Φ, Continuous f ∧ ∀ z, f z ∈ Icc (0 : ℝ) 1) ∧
      ∀ x y, x ≠ y → ∃ f ∈ Φ, f x = 1 ∧ f y = 0 := by
  have := spread_offDiagonal h
  have := NoS.pfa_regular (X := {p : X × X // p.1 ≠ p.2}) hPFA
  have h1 (p : {p : X × X // p.1 ≠ p.2}) : ∃ f : X → ℝ, Continuous f ∧
      (∀ z, f z ∈ Icc (0 : ℝ) 1) ∧ ∀ᶠ q in 𝓝 p, f q.val.1 = 1 ∧ f q.val.2 = 0 := by
    obtain ⟨f, hf, hf01, hf1, hf0⟩ := exists_bump (isClosed_singleton (x := p.val.2)).isOpen_compl
      (x := p.val.1) p.property
    have hf0 : f p.val.2 = 0 := hf0 _ fun h ↦ h rfl
    refine ⟨fun z ↦ max 0 (min 1 (2 * f z - 1 / 2)), by fun_prop, fun z ↦ ⟨le_max_left _ _,
      max_le zero_le_one (min_le_left _ _)⟩, ?_⟩
    have h2 : ∀ᶠ q : {p : X × X // p.1 ≠ p.2} in 𝓝 p, 3 / 4 < f q.val.1 :=
      (hf.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt.eventually_const_lt
        (by change _ < f p.val.1; rw [hf1]; norm_num)
    have h3 : ∀ᶠ q : {p : X × X // p.1 ≠ p.2} in 𝓝 p, f q.val.2 < 1 / 4 :=
      (hf.comp (continuous_snd.comp continuous_subtypeVal)).continuousAt.eventually_lt_const
        (by change f p.val.2 < _; rw [hf0]; norm_num)
    filter_upwards [h2, h3] with q hq hq'
    exact ⟨by rw [min_eq_left (by linarith), max_eq_right zero_le_one],
      max_eq_left ((min_le_right _ _).trans (by linarith))⟩
  choose f hf hf01 hfn using h1
  obtain ⟨T, hT, hTu⟩ := countable_cover_nhds hfn
  refine ⟨insert (fun _ ↦ 0) (f '' T), (hT.image f).insert _, insert_nonempty _ _,
    forall_mem_insert.2 ⟨⟨continuous_const, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩,
      forall_mem_image.2 fun p _ ↦ ⟨hf p, hf01 p⟩⟩, fun x y hxy ↦ ?_⟩
  have h2 : (⟨(x, y), hxy⟩ : {p : X × X // p.1 ≠ p.2}) ∈ ⋃ p ∈ T, _ := hTu ▸ mem_univ _
  obtain ⟨p, hp, h3⟩ := mem_iUnion₂.1 h2
  exact ⟨f p, mem_insert_of_mem _ (mem_image_of_mem f hp), h3⟩

/-- Injective tuples form a space of countable spread. -/
private theorem spread_tuples [T35Space X] (hPFA : PFA) (h : FunSpread X) (n : ℕ) :
    CountableSpread {T : Fin n → X // Function.Injective T} := by
  classical
  obtain ⟨Φ, hΦ, hΦn, hΦc, hsep⟩ := exists_separating hPFA h
  have := hΦ.to_subtype
  have := hΦn.to_subtype
  constructor
  intro s hs
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
  have h1 (T : s) : ∃ c : Fin n → Fin n → Φ, ∀ i j, i ≠ j →
      (c i j).val (T.val.val i) = 1 ∧ (c i j).val (T.val.val j) = 0 := by
    have h2 (i j : Fin n) : ∃ c : Φ, i ≠ j → c.val (T.val.val i) = 1 ∧ c.val (T.val.val j) = 0 := by
      by_cases hij : i = j
      · exact ⟨Classical.arbitrary _, fun h ↦ (h hij).elim⟩
      · obtain ⟨f, hf, h3⟩ := hsep _ _ (T.val.property.ne hij)
        exact ⟨⟨f, hf⟩, fun _ ↦ h3⟩
    choose c hc using h2
    exact ⟨c, hc⟩
  choose c hc using h1
  have h2 (T : s) : ∃ U : Fin n → Set X, (∀ i, IsOpen (U i) ∧ T.val.val i ∈ U i) ∧
      ∀ T' : s, (∀ i, T'.val.val i ∈ U i) → T' = T := by
    obtain ⟨W, hW, hWs⟩ := hs T.val T.property
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    have hp : T.val.val ∈ W' := by
      have : T.val ∈ Subtype.val ⁻¹' W' ∩ s := hWs ▸ mem_singleton _
      exact this.1
    obtain ⟨U, hU, hUW⟩ := isOpen_pi_iff'.1 hW' _ hp
    refine ⟨U, hU, fun T' hT' ↦ ?_⟩
    have h2 : T'.val ∈ Subtype.val ⁻¹' W' ∩ s := ⟨hUW fun i _ ↦ hT' i, T'.property⟩
    rw [hWs] at h2
    exact Subtype.ext h2
  choose U hU hUT using h2
  choose u hu hu01 hu1 hu0 using fun (T : s) i ↦ exists_bump (hU T i).1 (hU T i).2
  have h3 (d : Fin n → Fin n → Φ) : Countable {T : s // c T = d} := by
    let e (i : Fin n) (z : X) : ℝ := ∏ j ∈ Finset.univ.erase i, (d i j).val z
    have he (i : Fin n) : Continuous (e i) :=
      continuous_finsetProd _ fun j _ ↦ (hΦc _ (d i j).property).1
    have he1 (T : {T : s // c T = d}) (i : Fin n) : e i (T.val.val.val i) = 1 :=
      Finset.prod_eq_one fun j hj ↦ by
        have h4 := (hc T.val i j (Finset.ne_of_mem_erase hj).symm).1
        rwa [T.property] at h4
    have he0 (T : {T : s // c T = d}) (i j : Fin n) (hij : i ≠ j) : e i (T.val.val.val j) = 0 :=
      Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hij.symm, Finset.mem_univ j⟩) (by
        have h4 := (hc T.val i j hij).2
        rwa [T.property] at h4)
    let F (T : {T : s // c T = d}) (z : X) : ℝ := max 0 (min 1 (∑ i, e i z * u T.val i z))
    have hF (T T' : {T : s // c T = d}) (i : Fin n) :
        F T (T'.val.val.val i) = u T.val i (T'.val.val.val i) := by
      have h4 := hu01 T.val i (T'.val.val.val i)
      change max 0 (min 1 (∑ j, e j _ * u T.val j _)) = _
      rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ i) fun j _ hj ↦ by
        rw [he0 T' j i hj, zero_mul], he1, one_mul, min_eq_right h4.2, max_eq_right h4.1]
    refine h _ F (fun T ↦ {g | ∀ i, 1 / 2 < g (T.val.val.val i)}) (fun T ↦ ?_) (fun T z ↦
      ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩) (fun T ↦ ?_) fun T T' ↦
      ⟨fun hT ↦ ?_, ?_⟩
    · exact continuous_const.max (continuous_const.min
        (continuous_finsetSum _ fun i _ ↦ (he i).mul (hu T.val i)))
    · simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const (continuous_apply _)
    · refine Subtype.ext (hUT T'.val T.val fun i ↦ ?_)
      by_contra h4
      have h5 : 1 / 2 < F T' (T.val.val.val i) := hT i
      rw [hF, hu0 _ _ _ h4] at h5
      norm_num at h5
    · rintro rfl i
      rw [hF, hu1]
      norm_num
  refine countable_coe_iff.1 ?_
  let g : s → Σ d, {T : s // c T = d} := fun T ↦ ⟨c T, T, rfl⟩
  have hg : Function.Injective g := fun T T' h ↦ by
    have := congrArg (fun p : Σ d, {T : s // c T = d} ↦ p.2.val) h
    exact this
  exact hg.countable

/-- Continuous images of hereditarily Lindelöf spaces cover hereditarily Lindelöf spaces. -/
theorem hereditarilyLindelof_of_cover {Z ι : Type*} [TopologicalSpace Z] [Countable ι]
    {A : ι → Type*} [∀ i, TopologicalSpace (A i)] [∀ i, HereditarilyLindelofSpace (A i)]
    (f : ∀ i, A i → Z) (hf : ∀ i, Continuous (f i)) (hc : ∀ z, ∃ i a, f i a = z) :
    HereditarilyLindelofSpace Z := by
  refine ⟨fun S _ ↦ ?_⟩
  have h1 : S = ⋃ i, f i '' (f i ⁻¹' S) := by
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨i, a, rfl⟩ := hc z
      exact mem_iUnion.2 ⟨i, a, hz, rfl⟩
    · obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.1 hz
      exact ha
  rw [h1]
  exact isLindelof_iUnion fun i ↦ (HereditarilyLindelofSpace.isLindelof _).image (hf i)

/-- Regular hereditarily Lindelöf spaces are perfectly normal. -/
theorem perfectlyNormalSpace {Z : Type*} [TopologicalSpace Z] [HereditarilyLindelofSpace Z]
    [RegularSpace Z] : PerfectlyNormalSpace Z where
  toNormalSpace := .of_regularSpace_lindelofSpace
  closed_gdelta s hs := by
    choose! U hU hUs using fun x (hx : x ∈ sᶜ) ↦
      (closed_nhds_basis x).mem_iff.1 (hs.isOpen_compl.mem_nhds hx)
    obtain ⟨t, ht, hts, htu⟩ := (HereditarilyLindelofSpace.isLindelof sᶜ)
      |>.elim_nhds_subcover U fun x hx ↦ (hU x hx).1
    have h1 : s = ⋂ x ∈ t, (U x)ᶜ := by
      refine Subset.antisymm (subset_iInter₂ fun x hx y hy h ↦ ?_) fun y hy ↦ ?_
      · exact hUs x (hts x hx) h hy
      · by_contra h
        obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (htu h)
        exact mem_iInter₂.1 hy x hx hxy
    rw [h1]
    exact .biInter ht fun x hx ↦ (hU x (hts x hx)).2.isOpen_compl.isGδ

/-- Under the Proper Forcing Axiom, countable spread of the function space implies that all finite
powers of `X` are hereditarily Lindelöf. -/
theorem powers_of_funSpread [T35Space X] (hPFA : PFA) (h : FunSpread X) (n : ℕ) :
    HereditarilyLindelofSpace (Fin n → X) := by
  classical
  have h1 (m : ℕ) : HereditarilyLindelofSpace {T : Fin m → X // Function.Injective T} := by
    have := spread_tuples hPFA h m
    exact NoS.pfa_regular hPFA
  refine hereditarilyLindelof_of_cover (ι := Σ m : Fin (n + 1), Fin n → Fin m)
    (A := fun q ↦ {T : Fin q.1 → X // Function.Injective T}) (fun q T i ↦ T.val (q.2 i))
    (fun q ↦ continuous_pi fun i ↦ (continuous_apply _).comp continuous_subtypeVal) fun z ↦ ?_
  let R : Finset X := Finset.univ.image z
  have hR : R.card ≤ n := by simpa using Finset.card_image_le (s := Finset.univ) (f := z)
  let e := R.equivFin
  have hz (i : Fin n) : z i ∈ R := Finset.mem_image_of_mem z (Finset.mem_univ i)
  refine ⟨⟨⟨R.card, by omega⟩, fun i ↦ e ⟨z i, hz i⟩⟩, ⟨fun j ↦ (e.symm j).val,
    Subtype.val_injective.comp e.symm.injective⟩, ?_⟩
  funext i
  simp

/-- The theorem of Velichko and Zenor: a subspace of the countable power of `C_p(X)` is separable if
the finite powers of `X` are hereditarily Lindelöf. -/
theorem hereditarilySeparable_power (h : ∀ n, HereditarilyLindelofSpace (Fin n → X)) :
    HereditarilySeparableSpace (ℕ → {f : X → ℝ // Continuous f}) := by
  classical
  refine ⟨fun A ↦ ?_⟩
  let P : Type := Σ n : ℕ, (Fin n → ℕ) × (Fin n → countableBasis ℝ)
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  let W (p : P) (g : A) : Set (Fin p.1 → X) :=
    {s | ∀ i, (g.val (p.2.1 i)).val (s i) ∈ (p.2.2 i).val}
  have hW (p : P) (g : A) : IsOpen (W p g) := by
    simp only [W, ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ (isOpen_of_mem_countableBasis (p.2.2 i).property).preimage
      ((g.val (p.2.1 i)).property.comp (continuous_apply i))
  have h1 (p : P) : ∃ T : Set A, T.Countable ∧ ⋃ g ∈ T, W p g = ⋃ g, W p g :=
    have := h p.1
    eq_open_union_countable (W p) (hW p)
  choose T hT hTW using h1
  refine ⟨⋃ p, T p, countable_iUnion hT, fun g ↦ mem_closure_iff.2 fun O hO hg ↦ ?_⟩
  obtain ⟨O₁, hO₁, rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨I, V, hV, hVO⟩ := isOpen_pi_iff.1 hO₁ _ hg
  have h2 (k : I) : ∃ (F : Finset X) (B : X → Set ℝ), (∀ x ∈ F, B x ∈ countableBasis ℝ ∧
      (g.val k).val x ∈ B x) ∧ ∀ f : {f : X → ℝ // Continuous f}, (∀ x ∈ F, f.val x ∈ B x) →
      f ∈ V k := by
    obtain ⟨V', hV', hVV⟩ := isOpen_induced_iff.1 (hV k k.property).1
    have h3 : (g.val k).val ∈ V' := by
      have := (hV k k.property).2
      rwa [← hVV] at this
    obtain ⟨F, B, hB, hBV⟩ := isOpen_pi_iff.1 hV' _ h3
    choose! B' hB' hgB' hBB' using fun x (hx : x ∈ F) ↦
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hB x hx).2 (hB x hx).1
    refine ⟨F, B', fun x hx ↦ ⟨hB' x hx, hgB' x hx⟩, fun f hf ↦ ?_⟩
    rw [← hVV]
    exact hBV fun x hx ↦ hBB' x hx (hf x hx)
  choose F B hB hBV using h2
  let J : Finset (Σ _ : I, X) := Finset.univ.sigma F
  let e := J.equivFin
  let p : P := ⟨J.card, fun i ↦ (e.symm i).val.1, fun i ↦ ⟨B (e.symm i).val.1 (e.symm i).val.2,
    (hB _ _ (Finset.mem_sigma.1 (e.symm i).property).2).1⟩⟩
  have h3 : (fun i ↦ (e.symm i).val.2) ∈ ⋃ g, W p g := mem_iUnion.2 ⟨g, fun i ↦
    (hB _ _ (Finset.mem_sigma.1 (e.symm i).property).2).2⟩
  rw [← hTW] at h3
  obtain ⟨g', hg', h4⟩ := mem_iUnion₂.1 h3
  refine ⟨g', hVO fun k hk ↦ hBV ⟨k, hk⟩ _ fun x hx ↦ ?_, mem_iUnion.2 ⟨p, hg'⟩⟩
  have h5 := h4 (e ⟨⟨⟨k, hk⟩, x⟩, Finset.mem_sigma.2 ⟨Finset.mem_univ _, hx⟩⟩)
  simpa [p] using h5

end TopologyByExample.OpenProblems.Resolved.SpreadPowers
