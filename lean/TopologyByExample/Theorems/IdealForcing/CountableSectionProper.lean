/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.CountableSection

/-!
# Properness of ideals testing countability of sections

An ideal tests whether the vertical sections of a Borel hull are countable at
every point of a prescribed set in Baire space. A positive Borel set contains
a Cantor set in one of these fibres. Given a dense open family, first take a
stronger condition in the family, then intersect with the old condition. The
intersection is still positive. Two disjoint Cantor subsets of one positive
section give compact refinements that are actual subsets, both in the family.

Close the countable model under these two choices. Start by refining to a
single fibre. At each stage use the next dense open family from the model to
split every member of the finite front. Intersect the successive unions.
Compactness gives a point on each branch and disjoint siblings give distinct
points. Thus the intersection is uncountable in the chosen fibre, so it is a
condition. Each dense family has a finite front in the model covering this
condition. Any further refinement has positive intersection with a member of
that front, proving predensity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.IdealForcing.Representation

namespace CountableSection

private abbrev X := ℕ → ℕ
private abbrev Y := ℕ → Bool
private abbrev Z := X × Y
private abbrev J := countableSections
private abbrev P (S : Set X) := IdealPoset Z (J S)

variable {S : Set X}

private theorem le_of_subset {p q : P S} (h : p.val ⊆ q.val) : IdealLe p q :=
  ⟨∅, borel_iff.mpr MeasurableSet.empty, fun _ hx ↦ hx.2 (h hx.1),
    fun _ _ ↦ Set.countable_empty⟩

private theorem positive_meet {p q : P S} (h : IdealLe p q) :
    p.val ∩ q.val ∉ J S := by
  obtain ⟨x, hx, hi⟩ := positive_section p.property.1 p.property.2
  intro hm
  refine hi (((small_section hm hx).union (small_section h hx)).mono ?_)
  intro y hy
  by_cases hq : (x, y) ∈ q.val
  · exact .inl ⟨hy, hq⟩
  exact .inr ⟨hy, hq⟩

private def prepend (b : Bool) (y : Y) : Y
  | 0 => b
  | n + 1 => y n

private theorem continuous_prepend (b : Bool) : Continuous (prepend b) := by
  apply continuous_pi
  rintro (_ | n)
  · exact continuous_const
  exact continuous_apply n

private theorem injective_prepend (b : Bool) : Injective (prepend b) :=
  fun _ _ h ↦ funext fun n ↦ congrFun h (n + 1)

private theorem split {B : Set Z} (hb : IsBorelSet B) (hp : B ∉ J S) :
    ∃ q : Bool → P S, (∀ b, IsCompact (q b).val ∧ (q b).val ⊆ B) ∧
      Disjoint (q false).val (q true).val ∧
      ∃ x ∈ S, ∀ z ∈ (q false).val, z.1 = x := by
  have : PolishSpace Y := {}
  obtain ⟨x, hx, hi⟩ := positive_section hb hp
  have hc : Continuous (Prod.mk x : Y → Z) := continuous_const.prodMk continuous_id
  obtain ⟨g, hg, hgc, hgi⟩ :=
    contains_cantor ((borel_iff.mp hb).preimage hc.measurable) hi
  let K (b : Bool) := range (Prod.mk x ∘ g ∘ prepend b)
  have hK (b : Bool) : IsCompact (K b) :=
    isCompact_range (hc.comp (hgc.comp (continuous_prepend b)))
  have hpos (b : Bool) : K b ∉ J S :=
    positive_range hx (hgi.comp (injective_prepend b))
  let q (b : Bool) : P S := ⟨K b, borel_iff.mpr (hK b).isClosed.measurableSet, hpos b⟩
  refine ⟨q, fun b ↦ ⟨hK b, ?_⟩, disjoint_left.mpr ?_, x, hx, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact hg (mem_range_self _)
  · rintro _ ⟨u, rfl⟩ ⟨v, he⟩
    have h : prepend true v = prepend false u := hgi (congrArg Prod.snd he)
    exact (by decide : true ≠ false) (congrFun h 0)
  rintro _ ⟨y, rfl⟩
  exact rfl

private def DenseOpen (D : Set (P S)) : Prop :=
  (∀ p, ∃ d ∈ D, IdealLe d p) ∧ (∀ d ∈ D, ∀ q, IdealLe q d → q ∈ D)

private theorem refine_dense (p : P S) {D : Set (P S)} (hd : DenseOpen D) :
    ∃ q : Bool → P S, (∀ b, IsCompact (q b).val ∧ (q b).val ⊆ p.val ∧ q b ∈ D) ∧
      Disjoint (q false).val (q true).val ∧
      ∃ x ∈ S, ∀ z ∈ (q false).val, z.1 = x := by
  obtain ⟨r, hr, h⟩ := hd.1 p
  have hb : IsBorelSet (r.val ∩ p.val) :=
    borel_iff.mpr ((borel_iff.mp r.property.1).inter (borel_iff.mp p.property.1))
  obtain ⟨q, hq, hdis, hx⟩ := split hb (positive_meet h)
  exact ⟨q, fun b ↦ ⟨(hq b).1, (hq b).2.trans inter_subset_right,
    hd.2 _ hr _ (le_of_subset ((hq b).2.trans inter_subset_left))⟩, hdis, hx⟩

private theorem predense {q r : P S} (hr : IdealLe r q)
    {T : Set (P S)} (ht : T.Finite) (hcover : q.val ⊆ ⋃ d ∈ T, d.val) :
    ∃ d ∈ T, ∃ w : P S, IdealLe w r ∧ IdealLe w d := by
  have hb (d : P S) : IsBorelSet (r.val ∩ d.val) :=
    borel_iff.mpr ((borel_iff.mp r.property.1).inter (borel_iff.mp d.property.1))
  obtain ⟨x, hx, hi⟩ := positive_section (hb q) (positive_meet hr)
  have pos : ∃ d ∈ T, r.val ∩ d.val ∉ J S := by
    by_contra! h
    refine hi ((ht.countable.biUnion (t := fun d _ ↦ Prod.mk x ⁻¹' (r.val ∩ d.val))
      fun d hd ↦ small_section (h d hd) hx).mono ?_)
    intro y hy
    obtain ⟨d, hd, hy'⟩ := mem_iUnion₂.mp (hcover hy.2)
    exact mem_iUnion₂.mpr ⟨d, hd, hy.1, hy'⟩
  obtain ⟨d, hd, hpos⟩ := pos
  exact ⟨d, hd, ⟨_, hb d, hpos⟩, le_of_subset inter_subset_left,
    le_of_subset inter_subset_right⟩

private theorem fuse (p : P S) (hp : IsCompact p.val)
    (hs : ∃ x ∈ S, ∀ z ∈ p.val, z.1 = x)
    (step : ℕ → P S → Bool → P S)
    (hsub : ∀ n r b, IsCompact (step n r b).val ∧ (step n r b).val ⊆ r.val)
    (hdis : ∀ n r, Disjoint (step n r false).val (step n r true).val)
    (D : ℕ → Set (P S)) (M : Set (P S)) (hm : p ∈ M)
    (hstep : ∀ n, ∀ r ∈ M, ∀ b, step n r b ∈ D n ∩ M) :
    ∃ q : P S, q.val ⊆ p.val ∧ ∀ n, ∀ r : P S, IdealLe r q →
      ∃ d ∈ D n ∩ M, ∃ w : P S, IdealLe w r ∧ IdealLe w d := by
  let F : ℕ → Y → P S := Nat.rec (fun _ ↦ p) fun n R y ↦ step n (R y) (y n)
  have hfin (n : ℕ) : (range (F n)).Finite := by
    induction n with
    | zero => exact (finite_singleton p).subset (range_subset_iff.mpr fun _ ↦ rfl)
    | succ n ih =>
      refine (ih.biUnion (t := fun r ↦ range (step n r)) (fun _ _ ↦ finite_range _)).subset ?_
      exact range_subset_iff.mpr fun y ↦ mem_biUnion (mem_range_self y) (mem_range_self (y n))
  have hmem (n : ℕ) (y : Y) : F n y ∈ M := by
    induction n with
    | zero => exact hm
    | succ n ih => exact (hstep n _ ih (y n)).2
  have hcomp (n : ℕ) (y : Y) : IsCompact (F n y).val := by
    cases n with
    | zero => exact hp
    | succ n => exact (hsub n (F n y) (y n)).1
  have hh (y : Y) : (⋂ n, (F n y).val).Nonempty := by
    apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
      (fun n ↦ (hsub n (F n y) (y n)).2) _ hp (fun n ↦ (hcomp n y).isClosed)
    intro n
    obtain ⟨x, _, hx⟩ := positive_section (F n y).property.1 (F n y).property.2
    obtain ⟨z, hz⟩ := Set.Infinite.nonempty (fun h ↦ hx h.countable)
    exact ⟨(x, z), hz⟩
  choose g hg using hh
  have hinj : Injective g := by
    intro u v he
    have one (n : ℕ) (heq : F n u = F n v) : u n = v n := by
      have hu : g v ∈ (step n (F n u) (u n)).val := he ▸ mem_iInter.mp (hg u) (n + 1)
      have hv : g v ∈ (step n (F n v) (v n)).val := mem_iInter.mp (hg v) (n + 1)
      rw [heq] at hu
      have hd := disjoint_left.mp (hdis n (F n v))
      cases hu' : u n <;> cases hv' : v n <;> try rfl
      · rw [hu'] at hu
        rw [hv'] at hv
        exact (hd hu hv).elim
      · rw [hu'] at hu
        rw [hv'] at hv
        exact (hd hv hu).elim
    have nodes (n : ℕ) : F n u = F n v := by
      induction n with
      | zero => rfl
      | succ n ih =>
        change step n (F n u) (u n) = step n (F n v) (v n)
        rw [ih, one n ih]
    exact funext fun n ↦ one n (nodes n)
  let E := ⋂ n, ⋃ d ∈ range (F n), d.val
  have hclosed : IsClosed E := by
    refine isClosed_iInter fun n ↦ (hfin n).isClosed_biUnion ?_
    rintro _ ⟨y, rfl⟩
    exact (hcomp n y).isClosed
  have hE : E ⊆ p.val := by
    intro z hz
    obtain ⟨_, ⟨y, rfl⟩, hz'⟩ := mem_iUnion₂.mp (mem_iInter.mp hz 0)
    exact hz'
  have hpos : E ∉ J S := by
    intro h
    obtain ⟨x, hx, hfix⟩ := hs
    refine not_countable_cantor_range hinj (((small_section h hx).image (Prod.mk x)).mono ?_)
    rintro _ ⟨y, rfl⟩
    have hy : g y ∈ E := mem_iInter.mpr fun n ↦
      mem_biUnion (mem_range_self y) (mem_iInter.mp (hg y) n)
    have he : (x, (g y).2) = g y := by rw [← hfix _ (hE hy)]
    exact ⟨_, show (x, (g y).2) ∈ E from he.symm ▸ hy, he⟩
  let q : P S := ⟨E, borel_iff.mpr hclosed.measurableSet, hpos⟩
  refine ⟨q, hE, fun n r hr ↦ ?_⟩
  obtain ⟨d, ⟨y, rfl⟩, hw⟩ := predense hr (hfin (n + 1)) (iInter_subset _ (n + 1))
  exact ⟨_, hstep n _ (hmem n y) (y n), hw⟩

end CountableSection

open CountableSection

/-- Every positive Borel set contains two disjoint compact positive sets. -/
public theorem countable_section_split {S : Set (ℕ → ℕ)} {B : Set ((ℕ → ℕ) × (ℕ → Bool))}
    (hb : IsBorelSet B) (hp : B ∉ countableSections S) :
    ∃ K ⊆ B, ∃ L ⊆ B, IsCompact K ∧ IsCompact L ∧ K ∉ countableSections S ∧
      L ∉ countableSections S ∧ Disjoint K L := by
  obtain ⟨q, hq, hd, _⟩ := split hb hp
  exact ⟨_, (hq false).2, _, (hq true).2, (hq false).1, (hq true).1, (q false).property.2,
    (q true).property.2, hd⟩

/-- Testing countability on the fibres over any nonempty set gives a proper
forcing, with no measurability hypothesis on the testing set. -/
public theorem countable_section_proper {S : Set (ℕ → ℕ)} (_hs : S.Nonempty) :
    IsProperIdealForcing ((ℕ → ℕ) × (ℕ → Bool)) (countableSections S) := by
  intro 𝒟 h𝒟
  have hd (D : Set (P S)) (h : D ∈ insert univ 𝒟) : DenseOpen D := by
    rcases h with rfl | h
    · exact ⟨fun p ↦ ⟨p, mem_univ _, le_of_subset Subset.rfl⟩,
        fun _ _ _ _ ↦ mem_univ _⟩
    exact h𝒟 D h
  have pick (p : P S) (D : Set (P S)) :
      ∃ q : Bool → P S, D ∈ insert univ 𝒟 →
        (∀ b, IsCompact (q b).val ∧ (q b).val ⊆ p.val ∧ q b ∈ D) ∧
        Disjoint (q false).val (q true).val ∧
        ∃ x ∈ S, ∀ z ∈ (q false).val, z.1 = x := by
    by_cases h : D ∈ insert univ 𝒟
    · obtain ⟨q, hq⟩ := refine_dense p (hd D h)
      exact ⟨q, fun _ ↦ hq⟩
    exact ⟨fun _ ↦ p, fun hh ↦ (h hh).elim⟩
  choose step hstep using pick
  let F : List (P S ⊕ Set (P S)) → P S ⊕ Set (P S)
    | [.inl p, .inr D] => .inl (step p D false)
    | [.inr D, .inl p] => .inl (step p D true)
    | _ => .inr univ
  refine ⟨F, ?_⟩
  intro M hc hm p hp
  have closed (r : P S) (hr : Sum.inl r ∈ M) (D : Set (P S)) (hD : Sum.inr D ∈ M)
      (b : Bool) : Sum.inl (step r D b) ∈ M := by
    cases b
    · exact hm [.inl r, .inr D] (by
        intro z hz
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    exact hm [.inr D, .inl r] (by
      intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
  let T := (insert univ 𝒟) ∩ Sum.inr ⁻¹' M
  have ht : T.Countable := (hc.preimage Sum.inr_injective).mono inter_subset_right
  have hu : Sum.inr univ ∈ M := hm [] (fun _ h ↦ (List.not_mem_nil h).elim)
  obtain ⟨D, he⟩ := ht.exists_eq_range ⟨univ, mem_insert _ _, hu⟩
  have hD (n : ℕ) : D n ∈ T := he.symm ▸ mem_range_self n
  have root := hstep p univ (mem_insert _ _)
  obtain ⟨q, hq, hpred⟩ := fuse (step p univ false) (root.1 false).1 root.2.2
    (fun n r ↦ step r (D n))
    (fun n r b ↦ ⟨((hstep r _ (hD n).1).1 b).1, ((hstep r _ (hD n).1).1 b).2.1⟩)
    (fun n r ↦ (hstep r _ (hD n).1).2.1) D (Sum.inl ⁻¹' M)
    (closed p hp _ hu false)
    (fun n r hr b ↦ ⟨((hstep r _ (hD n).1).1 b).2.2, closed r hr _ (hD n).2 b⟩)
  refine ⟨q, le_of_subset (hq.trans (root.1 false).2.1), ?_⟩
  intro d hd' hdm r hr
  have h : d ∈ T := ⟨.inr hd', hdm⟩
  rw [he] at h
  obtain ⟨n, rfl⟩ := h
  obtain ⟨w, hw, hw'⟩ := hpred n r hr
  exact ⟨w, hw.1, hw.2, hw'⟩

end TopologyByExample.IdealForcing.Representation
