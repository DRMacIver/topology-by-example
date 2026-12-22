/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Theorems.CountableSpread

/-!
# Open colouring and nontrivial fibres

Following the three-neighbourhood argument of Kunen, *Locally Connected HL Compacta*,
§4, use OCA to obtain countably many classes. Inside each class the overlaps of
the projected neighbourhoods have a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenColouring

variable {X Y I : Type} [TopologicalSpace X] [CountableSpread X]
  [MetricSpace Y] [SeparableSpace Y]

/-- Colour the indices by whether one projected neighbourhood sees the other point. -/
theorem countable_colouring (oca : SetTheory.OCA) {f : X → Y}
    (x : I → X) (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i)
    (F : I → Set Y) (hc : ∀ i, IsClosed (F i)) (hs : ∀ i, f '' U i ⊆ F i) :
    ∃ c : I → ℕ, ∀ i j, c i = c j → f (x i) ∈ F j ∨ f (x j) ∈ F i := by
  classical
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis Y
  have : Countable B := hB
  let Z := Y × (B → ℕ)
  let code (i : I) : Z := (f (x i), fun b ↦ if b.val ⊆ (F i)ᶜ then 1 else 0)
  let R : Set (Z × Z) := ⋃ b : B, {p | p.1.1 ∈ b.val ∧ p.2.2 b = 1}
  have hr : IsOpen R := by
    apply isOpen_iUnion
    intro b
    have hh : Continuous (fun p : Z × Z ↦ p.2.2 b) :=
      (continuous_apply b).comp (continuous_snd.comp continuous_snd)
    exact ((hb.isOpen b.property).preimage (continuous_fst.comp continuous_fst)).inter
      ((isOpen_discrete ({1} : Set ℕ)).preimage hh)
  have he (i j) : (code i, code j) ∈ R ↔ f (x i) ∉ F j := by
    unfold R
    rw [mem_iUnion]
    constructor
    · rintro ⟨b, h, h'⟩
      have hb' : b.val ⊆ (F j)ᶜ := by simpa [code] using h'
      exact hb' h
    · intro h
      obtain ⟨b, h₁, h₂, h₃⟩ := hb.exists_subset_of_mem_open
        (show f (x i) ∈ (F j)ᶜ from h) (hc j).isOpen_compl
      exact ⟨⟨b, h₁⟩, h₂, ite_eq_left h₃⟩
  let v := Set.rangeFactorization code
  let K := (Prod.map Subtype.val Subtype.val : range code × range code → Z × Z) ⁻¹'
    (R ∩ Prod.swap ⁻¹' R)
  have hk : IsOpen K := (hr.inter (hr.preimage continuous_swap)).preimage
    (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have hv (i j) : (v i, v j) ∈ K ↔ f (x i) ∉ F j ∧ f (x j) ∉ F i :=
    and_congr (he i j) (he j i)
  let := metrizableSpaceMetric (range code)
  rcases oca (range code) K hk (fun _ _ h ↦ ⟨h.2, h.1⟩) with
    ⟨H, hu, hH⟩ | ⟨C, hu, hC⟩
  · obtain ⟨g, hg⟩ := (Set.rangeFactorization_surjective (f := code)).hasRightInverse
    exfalso
    apply hu
    refine countable_coe_iff.mp (CountableSpread.countable_index (fun i : H ↦ x (g i))
      (fun i ↦ U (g i)) (fun i ↦ ho _) ?_)
    intro i j
    refine ⟨fun h ↦ ?_, by rintro rfl; exact hx _⟩
    by_contra hn
    have hmem : (v (g i), v (g j)) ∈ K := by
      rw [show v (g i) = i.val from hg _, show v (g j) = j.val from hg _]
      exact hH _ i.property _ j.property (fun e ↦ hn (Subtype.ext e))
    exact ((hv _ _).mp hmem).2 (hs _ (mem_image_of_mem _ h))
  · have hex (i : I) : ∃ n, v i ∈ C n :=
      mem_iUnion.mp (hu.symm ▸ mem_univ (v i))
    choose c h using hex
    refine ⟨c, fun i j hij ↦ ?_⟩
    by_cases e : v i = v j
    · have eq : f (x i) = f (x j) := congrArg (fun z : range code ↦ z.val.1) e
      exact Or.inl (eq.symm ▸ hs _ (mem_image_of_mem _ (hx j)))
    by_contra! hn
    exact hC _ _ (h i) _ (hij.symm ▸ h j) e ((hv _ _).mpr hn)

private theorem countable_hits {E : Set Y} (F : E → Set Y) (hc : ∀ i, IsClosed (F i))
    {J : Type} [Countable J] (c : E → J)
    (hh : ∀ i j, c i = c j → i.val ∈ F j ∨ j.val ∈ F i) :
    ∃ S : Set E, S.Countable ∧ E ⊆ ⋃ i ∈ S, F i := by
  classical
  have aux (n : J) : ∃ S : Set E, S.Countable ∧
      ∀ i : E, c i = n → i.val ∈ ⋃ j ∈ S, F j := by
    obtain ⟨D, hd, hs, hcl⟩ := exists_countable_dense_subset {i | c i = n}
    by_cases h : ∀ i : E, c i = n → i.val ∈ ⋃ j ∈ D, F j
    · exact ⟨D, hd, h⟩
    push Not at h
    obtain ⟨i, hi, hn⟩ := h
    have hsub : D ⊆ Subtype.val ⁻¹' F i := by
      intro j hj
      exact (hh i j (hi.trans (show c j = n from hs hj).symm)).resolve_left
        fun h ↦ hn (mem_biUnion hj h)
    exact ⟨{i}, countable_singleton _, fun j hj ↦ mem_biUnion (mem_singleton i)
      (show j.val ∈ F i from closure_minimal hsub
        ((hc i).preimage continuous_subtypeVal) (hcl hj))⟩
  choose S hs h using aux
  refine ⟨⋃ n, S n, countable_iUnion hs, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (h (c ⟨y, hy⟩) ⟨y, hy⟩ rfl)
  exact mem_biUnion (mem_iUnion.mpr ⟨_, hi⟩) hm

/-- Points of the base that have lifts in at least two of the three sets. -/
def overlaps (f : X → Y) (A B C : Set X) : Set Y :=
  (f '' A ∩ f '' B) ∪ (f '' A ∩ f '' C) ∪ (f '' B ∩ f '' C)

omit [CountableSpread X] [SeparableSpace Y] in
theorem overlaps_closed {f : X → Y} (hf : IsClosedMap f)
    {A B C : Set X} (a : IsClosed A) (b : IsClosed B) (c : IsClosed C) :
    IsClosed (overlaps f A B C) :=
  (((hf _ a).inter (hf _ b)).union ((hf _ a).inter (hf _ c))).union
    ((hf _ b).inter (hf _ c))

private theorem label (oca : SetTheory.OCA) {f : X → Y} (hf : IsClosedMap f)
    {E : Set Y} (A : E → Set X) (ha : ∀ i, IsClosed (A i))
    (hit : ∀ i, i.val ∈ f '' interior (A i)) :
    ∃ c : E → ℕ, ∀ i j, c i = c j → i.val ∈ f '' A j ∨ j.val ∈ f '' A i := by
  choose x hx he using hit
  obtain ⟨c, hc⟩ := countable_colouring oca (f := f) x (fun i ↦ interior (A i))
    (fun _ ↦ isOpen_interior) hx (fun i ↦ f '' A i) (fun i ↦ hf _ (ha i))
    (fun _ ↦ image_mono interior_subset)
  exact ⟨c, fun i j hij ↦ by simpa only [he] using hc i j hij⟩

/-- For three closed patches over each point of a set, with interiors meeting that
fibre, countably many of their pairwise projection overlaps already cover the set. -/
theorem countable_overlap_cover (oca : SetTheory.OCA) {f : X → Y} (hf : IsClosedMap f)
    {E : Set Y} (A B C : E → Set X)
    (ha : ∀ i, IsClosed (A i)) (hb : ∀ i, IsClosed (B i)) (hc : ∀ i, IsClosed (C i))
    (a : ∀ i, i.val ∈ f '' interior (A i)) (b : ∀ i, i.val ∈ f '' interior (B i))
    (c : ∀ i, i.val ∈ f '' interior (C i)) :
    ∃ S : Set E, S.Countable ∧ E ⊆ ⋃ i ∈ S, overlaps f (A i) (B i) (C i) := by
  obtain ⟨p, hp⟩ := label oca hf A ha a
  obtain ⟨q, hq⟩ := label oca hf B hb b
  obtain ⟨r, hr⟩ := label oca hf C hc c
  refine countable_hits _ (fun i ↦ overlaps_closed hf (ha i) (hb i) (hc i))
    (fun i ↦ (p i, q i, r i)) ?_
  intro i j h
  simp only [Prod.mk.injEq] at h
  have h₁ := hp i j h.1
  have h₂ := hq i j h.2.1
  have h₃ := hr i j h.2.2
  simp only [overlaps, mem_union, mem_inter_iff]
  tauto

omit [CountableSpread X] in
private theorem disjoint_closed [T3Space X] {x y : X} (h : x ≠ y) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∈ 𝓝 x ∧ B ∈ 𝓝 y ∧ Disjoint A B := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  obtain ⟨A, ha, hca, sa⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  obtain ⟨B, hb, hcb, sb⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hy)
  exact ⟨A, B, hca, hcb, ha, hb, hd.mono sa sb⟩

omit [CountableSpread X] [MetricSpace Y] [SeparableSpace Y] in
private theorem three_patches [T3Space X] {f : X → Y} {y : Y}
    (hp : IsPreconnected (f ⁻¹' {y})) (hn : (f ⁻¹' {y}).Nontrivial) :
    ∃ A B C : Set X, IsClosed A ∧ IsClosed B ∧ IsClosed C ∧
      y ∈ f '' interior A ∧ y ∈ f '' interior B ∧ y ∈ f '' interior C ∧
      Disjoint A B ∧ Disjoint A C ∧ Disjoint B C := by
  obtain ⟨x, hx, z, hz, h⟩ := hn
  have hsub : ¬ f ⁻¹' {y} ⊆ {x, z} := by
    intro hs
    have hd : IsDiscrete (f ⁻¹' {y}) := ((finite_singleton z).insert x).isDiscrete.mono hs
    exact h (hp.isDiscrete_iff_subsingleton.mp hd hx hz)
  obtain ⟨w, hw, hw'⟩ := not_subset.mp hsub
  obtain ⟨A, B, a, b, ha, hb, hab⟩ := disjoint_closed h
  obtain ⟨D, C, d, c, hd, hc, hdc⟩ := disjoint_closed (show x ≠ w by grind)
  obtain ⟨E, F, e, g, he, hg, heg⟩ := disjoint_closed (show z ≠ w by grind)
  exact ⟨A ∩ D, B ∩ E, C ∩ F, a.inter d, b.inter e, c.inter g,
    ⟨x, mem_interior_iff_mem_nhds.mpr (Filter.inter_mem ha hd), hx⟩,
    ⟨z, mem_interior_iff_mem_nhds.mpr (Filter.inter_mem hb he), hz⟩,
    ⟨w, mem_interior_iff_mem_nhds.mpr (Filter.inter_mem hc hg), hw⟩,
    hab.mono inter_subset_left inter_subset_left,
    hdc.mono inter_subset_right inter_subset_left,
    heg.mono inter_subset_right inter_subset_right⟩

omit [CountableSpread X] [MetricSpace Y] [SeparableSpace Y] [TopologicalSpace X] in
private theorem lifts {f : X → Y} {A B : Set X} {y : Y}
    (hd : Disjoint A B) (h : y ∈ f '' A ∩ f '' B) :
    (f ⁻¹' {y}).Nontrivial := by
  obtain ⟨⟨x, hx, he⟩, z, hz, he'⟩ := h
  exact ⟨x, he, z, he', fun e ↦ disjoint_left.mp hd hx (e.symm ▸ hz)⟩

/-- Under OCA the locus of nontrivial connected fibres is a countable union of
closed sets for any closed map from a regular Hausdorff space of countable spread
to a separable metric space, provided all fibres are preconnected. -/
theorem isGδ_trivial_fibres [T3Space X] (oca : SetTheory.OCA) {f : X → Y}
    (hf : IsClosedMap f) (hp : ∀ y, IsPreconnected (f ⁻¹' {y})) :
    IsGδ {y | (f ⁻¹' {y}).Subsingleton} := by
  let E := {y | (f ⁻¹' {y}).Nontrivial}
  choose A B C ha hb hc a b c ab ac bc using
    fun i : E ↦ three_patches (hp i.val) i.property
  obtain ⟨S, hs, he⟩ := countable_overlap_cover oca hf A B C ha hb hc a b c
  have h : E = ⋃ i ∈ S, overlaps f (A i) (B i) (C i) := by
    refine he.antisymm (iUnion₂_subset fun i _ y hy ↦ ?_)
    rcases hy with (h | h) | h
    · exact lifts (ab i) h
    · exact lifts (ac i) h
    · exact lifts (bc i) h
  have he' : {y | (f ⁻¹' {y}).Subsingleton} = Eᶜ := by
    ext y
    exact not_nontrivial_iff.symm
  rw [he', h, compl_iUnion₂]
  exact IsGδ.biInter hs fun i _ ↦
    (overlaps_closed hf (ha i) (hb i) (hc i)).isOpen_compl.isGδ

/-- To meet every nontrivial fibre by countably many sets satisfying a property,
it suffices to meet the fibres over each closed patch overlap by one such set. -/
theorem countable_family_meeting_fibres [T3Space X] (oca : SetTheory.OCA) {f : X → Y}
    (hf : IsClosedMap f) (hp : ∀ y, IsPreconnected (f ⁻¹' {y})) {P : Set X → Prop}
    (patch : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ K : Set X, P K ∧ f '' A ∩ f '' B ⊆ f '' K) :
    ∃ 𝒦 : Set (Set X), 𝒦.Countable ∧ (∀ K ∈ 𝒦, P K) ∧
      ∀ y, (f ⁻¹' {y}).Nontrivial → ∃ K ∈ 𝒦, (K ∩ f ⁻¹' {y}).Nonempty := by
  let E := {y | (f ⁻¹' {y}).Nontrivial}
  choose A B C ha hb hc a b c ab ac bc using
    fun i : E ↦ three_patches (hp i.val) i.property
  obtain ⟨S, hs, he⟩ := countable_overlap_cover oca hf A B C ha hb hc a b c
  choose L pl hl using fun i ↦ patch _ _ (ha i) (hb i) (ab i)
  choose M pm hm using fun i ↦ patch _ _ (ha i) (hc i) (ac i)
  choose N pn hn using fun i ↦ patch _ _ (hb i) (hc i) (bc i)
  refine ⟨L '' S ∪ M '' S ∪ N '' S,
    ((hs.image L).union (hs.image M)).union (hs.image N), ?_, ?_⟩
  · rintro _ ((⟨i, -, rfl⟩ | ⟨i, -, rfl⟩) | ⟨i, -, rfl⟩)
    · exact pl i
    · exact pm i
    · exact pn i
  intro y hy
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (he hy)
  rcases h with (h | h) | h
  · obtain ⟨x, hx, e⟩ := hl i h
    exact ⟨L i, Or.inl (Or.inl (mem_image_of_mem _ hi)), x, hx, e⟩
  · obtain ⟨x, hx, e⟩ := hm i h
    exact ⟨M i, Or.inl (Or.inr (mem_image_of_mem _ hi)), x, hx, e⟩
  · obtain ⟨x, hx, e⟩ := hn i h
    exact ⟨N i, Or.inr (mem_image_of_mem _ hi), x, hx, e⟩

/-- If over each point of a set one can find three patches as above, but each triple's
overlap meets the set in only countably many points, the set itself is countable. -/
theorem countable_of_countable_overlaps (oca : SetTheory.OCA) {f : X → Y}
    (hf : IsClosedMap f) (E : Set Y)
    (h : ∀ y ∈ E, ∃ A B C : Set X, IsClosed A ∧ IsClosed B ∧ IsClosed C ∧
      y ∈ f '' interior A ∧ y ∈ f '' interior B ∧ y ∈ f '' interior C ∧
      (E ∩ overlaps f A B C).Countable) :
    E.Countable := by
  choose A B C ha hb hc a b c hsmall using fun i : E ↦ h i.val i.property
  obtain ⟨S, hs, he⟩ := countable_overlap_cover oca hf A B C ha hb hc a b c
  refine (hs.biUnion (fun i _ ↦ hsmall i)).mono fun y hy ↦ ?_
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (he hy)
  exact mem_biUnion hi ⟨hy, hi'⟩

end TopologyByExample.OpenColouring
