/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.OpenProblems.Resolved.SplittingFunctions

/-!
# A countably tight Sokolov space whose square is not countably tight

Assume the continuum hypothesis, and let `f h : ω₁ → {0, 1}`, for `h < ω₁`, be functions such that
finitely many sufficiently late ones have each constant value infinitely often on any given
infinite countable set. Let `D = ω₁ × {0, 1}` and let `X` be `D` together with one point `∞`. The
points of `D` are isolated, and the neighbourhoods of `∞` are the sets whose complement is covered
by finitely many of the graphs `I h` of the restrictions of `f h` to `h`, up to a finite set.

Every neighbourhood of `∞` has a countable complement, and so `X` is a Sokolov space: for a
sufficiently closed countable set `E` which contains `∞`, the map which is the identity on `E` and
sends all other points to `∞` preserves given closed sets in the finite powers of `X`. This
argument is due to V. V. Tkachuk (Comment. Math. Univ. Carolin. 46 (2005)). The choice of the
functions and a `Δ`-system argument show that `X` has countable tightness. In the square the
points `((a, 0), (a, 1))` accumulate at `(∞, ∞)`, but no countable set of them does.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.SquareTightness

/-! ### Spaces with one nonisolated point -/

section Point

variable {D : Type} (F : Filter D)

/-- The set `D` of isolated points together with a point whose neighbourhoods are given by a
filter. -/
def Space (_ : Filter D) : Type := Option D

/-- The points of `D` are isolated and the neighbourhoods of the additional point are given by the
filter. -/
instance instTopologicalSpaceSpace : TopologicalSpace (Space F) :=
  nhdsAdjoint (none : Option D) (F.map some)

variable {F}

/-- The nonisolated point. -/
def pt : Space F := (none : Option D)

/-- The isolated points. -/
def iso (d : D) : Space F := some d

private theorem isOpen_iff {U : Set (Space F)} : IsOpen U ↔ (pt ∈ U → iso ⁻¹' U ∈ F) := Iff.rfl

private theorem cases_point (x : Space F) : x = pt ∨ ∃ d, x = iso d := by
  cases x with
  | none => exact .inl rfl
  | some d => exact .inr ⟨d, rfl⟩

private theorem isOpen_singleton_iso (d : D) : IsOpen ({iso d} : Set (Space F)) :=
  isOpen_iff.mpr fun h ↦ (Option.some_ne_none d (mem_singleton_iff.mp h).symm).elim

private theorem t35 (hF : ∀ d, {d}ᶜ ∈ F) : T35Space (Space F) := by
  have hcl {U : Set (Space F)} (hU : pt ∈ U) : IsClosed U :=
    ⟨isOpen_iff.mpr fun h ↦ (h hU).elim⟩
  have hcs (d : D) : IsClosed ({iso d} : Set (Space F)) := by
    refine ⟨isOpen_iff.mpr fun _ ↦ mem_of_superset (hF d) fun e he h ↦ he ?_⟩
    exact Option.some_injective D (mem_singleton_iff.mp h)
  have hz : ZeroDimensionalSpace (Space F) := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen)
      fun p U hp hU ↦ ?_
    obtain rfl | ⟨d, rfl⟩ := cases_point p
    · exact ⟨U, ⟨hcl hp, hU⟩, hp, Subset.rfl⟩
    · exact ⟨{iso d}, ⟨hcs d, isOpen_singleton_iso d⟩, rfl, singleton_subset_iff.mpr hp⟩
  have h1 : T1Space (Space F) := by
    refine ⟨fun p ↦ ?_⟩
    obtain rfl | ⟨d, rfl⟩ := cases_point p
    · exact hcl rfl
    · exact hcs d
  exact { }

/-- Iterating a countable enlargement of countable sets. -/
private theorem exists_closed {X : Type} (Φ : Set X → Set X)
    (hc : ∀ E, E.Countable → (Φ E).Countable) :
    ∃ E : ℕ → Set X, (∀ n, (E n).Countable) ∧ Monotone E ∧ ∀ n, Φ (E n) ⊆ E (n + 1) := by
  let E : ℕ → Set X := fun n ↦ Nat.rec ∅ (fun _ F ↦ F ∪ Φ F) n
  refine ⟨E, fun n ↦ ?_, monotone_nat_of_le_succ fun n ↦ subset_union_left,
    fun n ↦ subset_union_right⟩
  induction n with
  | zero => exact countable_empty
  | succ n ih => exact ih.union (hc _ ih)

open Classical in
/-- The map which is the identity on `E` and sends all other points to the nonisolated point. -/
noncomputable def retr (E : Set (Space F)) (x : Space F) : Space F := if x ∈ E then x else pt

private theorem continuous_retr (E : Set (Space F)) : Continuous (retr E) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun h ↦ ?_
  have hp : pt ∈ U := by
    have : retr E pt = pt := by simp [retr]
    exact this ▸ h
  refine mem_of_superset (isOpen_iff.mp hU hp) fun d hd ↦ ?_
  change retr E (iso d) ∈ U
  unfold retr
  split_ifs
  exacts [hd, hp]

/-- A space with one nonisolated point whose neighbourhoods have countable complements is a
Sokolov space. -/
private theorem sokolov (hF : ∀ d, {d}ᶜ ∈ F) (hc : ∀ s ∈ F, sᶜ.Countable) :
    QagtPartQ2.IsSokolovSpace (Space F) := by
  refine ⟨t35 hF, fun K hK ↦ ?_⟩
  have hC (n : ℕ) (q : Fin (n + 1) → Space F) : ∃ C : Set (Space F), C.Countable ∧
      (q ∉ K n → ∀ p : Fin (n + 1) → Space F, (∀ i, p i = q i ∨ q i = pt ∧ p i ∉ C) →
        p ∉ K n) := by
    by_cases hq : q ∈ K n
    · exact ⟨∅, countable_empty, fun h ↦ (h hq).elim⟩
    obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp (hK n).isOpen_compl q hq
    refine ⟨⋃ i ∈ {i | q i = pt}, (u i)ᶜ, (to_countable _).biUnion fun i hi ↦ ?_,
      fun _ p hp ↦ hs fun i _ ↦ ?_⟩
    · have h1 := hc _ (isOpen_iff.mp (hu i).1 (hi ▸ (hu i).2))
      refine (h1.image iso).mono fun x hx ↦ ?_
      obtain rfl | ⟨d, rfl⟩ := cases_point x
      · exact (hx (hi ▸ (hu i).2)).elim
      · exact ⟨d, hx, rfl⟩
    · obtain h | ⟨h, h'⟩ := hp i
      · exact h ▸ (hu i).2
      · by_contra hx
        exact h' (mem_biUnion (x := i) h hx)
  choose C hC hCK using hC
  let Φ : Set (Space F) → Set (Space F) := fun E ↦
    ⋃ n : ℕ, ⋃ q ∈ {q : Fin (n + 1) → Space F | ∀ i, q i ∈ insert pt E}, C n q
  have hΦ (E : Set (Space F)) (hE : E.Countable) : (Φ E).Countable := by
    refine countable_iUnion fun n ↦ Countable.biUnion ?_ fun q _ ↦ hC n q
    have := countable_univ_pi (α := Fin (n + 1)) (s := fun _ ↦ insert pt E) fun _ ↦ hE.insert pt
    exact this.mono fun q hq ↦ mem_univ_pi.mpr hq
  obtain ⟨E, hE, hm, hs⟩ := exists_closed Φ hΦ
  have hr (x : Space F) : retr (⋃ n, E n) x ∈ insert pt (⋃ n, E n) := by
    unfold retr
    split_ifs with h
    exacts [mem_insert_of_mem _ h, mem_insert _ _]
  refine ⟨retr (⋃ n, E n), continuous_retr _, ?_, fun n p hp ↦ ?_⟩
  · have := (((countable_iUnion hE).insert pt).mono (range_subset_iff.mpr hr)).to_subtype
    refine ⟨range singleton, countable_range _, fun U hU x hx ↦
      ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩
  · by_contra hq
    refine hCK n _ hq p (fun i ↦ ?_) hp
    by_cases h : p i ∈ ⋃ n, E n
    · exact .inl (by simp [retr, h])
    refine .inr ⟨by simp [retr, h], fun hi ↦ h ?_⟩
    have hx (i : Fin (n + 1)) : ∃ m, (retr (⋃ n, E n) ∘ p) i ∈ insert pt (E m) := by
      obtain h | h := hr (p i)
      · exact ⟨0, .inl h⟩
      · obtain ⟨m, hm⟩ := mem_iUnion.mp h
        exact ⟨m, .inr hm⟩
    choose m hm' using hx
    refine mem_iUnion.mpr ⟨_, hs (Finset.univ.sup m) (mem_iUnion.mpr ⟨n, ?_⟩)⟩
    refine mem_biUnion (x := retr (⋃ n, E n) ∘ p) (fun i ↦ ?_) hi
    exact insert_subset_insert (hm (Finset.le_sup (Finset.mem_univ i))) (hm' i)

end Point

/-! ### The filter given by a family of functions -/

section Family

variable (f : OmegaOne → OmegaOne → Bool)

/-- The part of `s` which is not covered by the graphs of the restrictions of `f h` to `h`, for `h`
in `G`. -/
def rest (s : Set (OmegaOne × Bool)) (G : Finset OmegaOne) : Set (OmegaOne × Bool) :=
  {d ∈ s | ∀ h ∈ G, ¬ (d.1 < h ∧ f h d.1 = d.2)}

/-- A set is small if up to finitely many points it is covered by finitely many of the graphs of
the restrictions of `f h` to `h`. -/
def IsSmall (s : Set (OmegaOne × Bool)) : Prop := ∃ G : Finset OmegaOne, (rest f s G).Finite

variable {f}

private theorem IsSmall.mono {s t : Set (OmegaOne × Bool)} (ht : IsSmall f t) (hst : s ⊆ t) :
    IsSmall f s := by
  obtain ⟨G, hG⟩ := ht
  exact ⟨G, hG.subset fun d hd ↦ ⟨hst hd.1, hd.2⟩⟩

private theorem IsSmall.of_finite {s : Set (OmegaOne × Bool)} (hs : s.Finite) : IsSmall f s :=
  ⟨∅, hs.subset fun _ hd ↦ hd.1⟩

private theorem IsSmall.union {s t : Set (OmegaOne × Bool)} (hs : IsSmall f s)
    (ht : IsSmall f t) : IsSmall f (s ∪ t) := by
  classical
  obtain ⟨G, hG⟩ := hs
  obtain ⟨H, hH⟩ := ht
  refine ⟨G ∪ H, (hG.union hH).subset ?_⟩
  rintro d ⟨hd | hd, h⟩
  · exact .inl ⟨hd, fun k hk ↦ h k (Finset.mem_union_left _ hk)⟩
  · exact .inr ⟨hd, fun k hk ↦ h k (Finset.mem_union_right _ hk)⟩

private theorem countable_below (h : OmegaOne) : {d : OmegaOne × Bool | d.1 < h}.Countable :=
  ((OmegaOne.countable_Iio h).prod (to_countable (univ : Set Bool))).mono
    fun _ hd ↦ mem_prod.mpr ⟨hd, mem_univ _⟩

private theorem IsSmall.countable {s : Set (OmegaOne × Bool)} (hs : IsSmall f s) :
    s.Countable := by
  obtain ⟨G, hG⟩ := hs
  refine (hG.countable.union (G.countable_toSet.biUnion fun h _ ↦ countable_below h)).mono
    fun d hd ↦ ?_
  by_cases h : ∃ h ∈ G, d.1 < h
  · obtain ⟨h, hG, hd⟩ := h
    exact .inr (mem_biUnion hG hd)
  · push Not at h
    exact .inl ⟨hd, fun k hk hdk ↦ (h k hk).not_gt hdk.1⟩

variable (f)

/-- The filter of the sets with small complement. -/
def smallFilter : Filter (OmegaOne × Bool) :=
  Filter.comk (IsSmall f) (.of_finite finite_empty) (fun _ ht _ hst ↦ ht.mono hst)
    fun _ hs _ ht ↦ hs.union ht

variable {f}

private theorem mem_smallFilter {s : Set (OmegaOne × Bool)} :
    s ∈ smallFilter f ↔ IsSmall f sᶜ := Filter.mem_comk

/-- The property of the family of functions which gives countable tightness. -/
def IsSplitting (f : OmegaOne → OmegaOne → Bool) : Prop :=
  ∀ b : Set OmegaOne, b.Infinite → b.Countable →
    ∃ z, b ⊆ Iio z ∧ ∀ G : Finset OmegaOne, (∀ h ∈ G, z ≤ h) → ∀ i,
      {a ∈ b | ∀ h ∈ G, f h a = i}.Infinite

/-- A set is small if all its countable subsets are small. -/
private theorem isSmall_of_countable (hf : IsSplitting f) {A : Set (OmegaOne × Bool)}
    (hA : ∀ C ⊆ A, C.Countable → IsSmall f C) : IsSmall f A := by
  classical
  by_contra hns
  have hunc : ¬ A.Countable := fun h ↦ hns (hA A Subset.rfl h)
  obtain ⟨i, hi⟩ : ∃ i, ¬ {a | (a, i) ∈ A}.Countable := by
    by_contra! h
    refine hunc ((countable_iUnion fun i ↦ (h i).image fun a ↦ (a, i)).mono ?_)
    exact fun d hd ↦ mem_iUnion.mpr ⟨d.2, d.1, hd, rfl⟩
  have hG (δ : OmegaOne) : IsSmall f {d ∈ A | d.1 < δ} :=
    hA _ (sep_subset _ _) ((countable_below δ).mono fun _ hd ↦ hd.2)
  choose G hG using hG
  have hR : ¬ (range fun δ ↦ insert δ (G δ)).Countable := by
    intro h
    refine not_countable_univ ((h.biUnion fun s _ ↦ s.countable_toSet).mono fun a _ ↦ ?_)
    exact mem_biUnion (mem_range_self a) (Finset.mem_insert_self a (G a))
  obtain ⟨Δ, n, p, hp, hpR, hΔ, hcard, hblock⟩ := Szentmiklossy.exists_delta_block_sequence _ hR
  choose a ha using hpR
  have hinj : Injective a := fun ξ ζ h ↦ hp (by rw [← ha ξ, ← ha ζ, h])
  have hne (ξ : OmegaOne) (h : a ξ ∉ Δ) : a ξ ∈ p ξ \ Δ :=
    Finset.mem_sdiff.mpr ⟨ha ξ ▸ Finset.mem_insert_self _ _, h⟩
  have hpos (ξ : OmegaOne) : (p ξ \ Δ).Nonempty := by
    rw [← Finset.card_pos, hcard ξ, Nat.pos_iff_ne_zero]
    rintro rfl
    have he (ζ : OmegaOne) : p ζ = Δ :=
      (Finset.sdiff_eq_empty_iff_subset.mp (Finset.card_eq_zero.mp (hcard ζ))).antisymm (hΔ ζ)
    obtain ⟨ζ, hζ⟩ := exists_gt ξ
    exact hζ.ne (hp ((he ξ).trans (he ζ).symm))
  have hmin : StrictMono fun ξ ↦ (p ξ \ Δ).min' (hpos ξ) := fun ξ ζ h ↦
    hblock ξ ζ h _ (Finset.min'_mem _ _) _ (Finset.min'_mem _ _)
  have hle {ξ c : OmegaOne} (hc : c ∈ p ξ \ Δ) : ξ ≤ c :=
    hmin.le_apply.trans (Finset.min'_le _ _ hc)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable Δ.countable_toSet
  have hinf : ({a | (a, i) ∈ A} \ Iic γ).Infinite := fun h ↦
    hi ((h.countable.union (OmegaOne.countable_Iic γ)).mono fun a ha ↦ by
      by_cases h : a ≤ γ
      exacts [.inr h, .inl ⟨ha, h⟩])
  let u := hinf.natEmbedding
  let b : Set OmegaOne := range fun n ↦ (u n).val
  have hbinf : b.Infinite := infinite_range_of_injective (Subtype.val_injective.comp u.injective)
  have hbA : b ⊆ {a | (a, i) ∈ A} \ Iic γ := range_subset_iff.mpr fun n ↦ (u n).property
  obtain ⟨z, hz, hsplit⟩ := hf b hbinf (countable_range _)
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ {ξ | a ξ ∈ Δ} ∪ Iic z := by
    by_contra! h
    exact not_countable_univ (((Δ.countable_toSet.preimage hinj).union
      (OmegaOne.countable_Iic z)).mono fun ξ _ ↦ h ξ)
  have hξa : a ξ ∉ Δ := fun h ↦ hξ (.inl h)
  have hzξ : z < ξ := not_le.mp fun h ↦ hξ (.inr h)
  refine (hsplit (p ξ \ Δ) (fun h hh ↦ hzξ.le.trans (hle hh)) (!i)).image
    (f := fun α ↦ (α, i)) (fun α _ β _ h ↦ congrArg Prod.fst h) ((hG (a ξ)).subset ?_)
  rintro _ ⟨α, ⟨hα, hval⟩, rfl⟩
  refine ⟨⟨(hbA hα).1, (hz hα).trans (hzξ.trans_le (hle (hne ξ hξa)))⟩, fun h hh ⟨h1, h2⟩ ↦ ?_⟩
  by_cases hhΔ : h ∈ Δ
  · exact (hbA hα).2 (h1.le.trans (hγ hhΔ))
  · have h3 := hval h (Finset.mem_sdiff.mpr ⟨ha ξ ▸ Finset.mem_insert_of_mem hh, hhΔ⟩)
    exact Bool.eq_not_self i |>.mp (h2.symm.trans h3)

private theorem countablyTight (hf : IsSplitting f) :
    CountablyTightSpace (Space (smallFilter f)) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
  obtain rfl | ⟨d, rfl⟩ := cases_point x
  swap
  · obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx _ (isOpen_singleton_iso d) rfl
    exact (hxA (mem_singleton_iff.mp hy ▸ hyA)).elim
  by_contra! hcon
  have hsmall : IsSmall f (iso ⁻¹' A) := by
    refine isSmall_of_countable hf fun C hC hCc ↦ ?_
    have h := hcon (iso '' C) (image_subset_iff.mpr hC) (hCc.image _)
    rw [mem_closure_iff] at h
    push Not at h
    obtain ⟨U, hU, hpU, hd⟩ := h
    refine (mem_smallFilter.mp (isOpen_iff.mp hU hpU)).mono fun d hdC hdU ↦ ?_
    exact (hd.subset ⟨hdU, mem_image_of_mem iso hdC⟩).elim
  have ho : IsOpen Aᶜ := isOpen_iff.mpr fun _ ↦
    mem_smallFilter.mpr (hsmall.mono fun d hd ↦ not_not.mp hd)
  obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx _ ho hxA
  exact hy hyA

/-- The square of the space is not countably tight. -/
private theorem not_countablyTight_square :
    ¬ CountablyTightSpace (Fin 2 → Space (smallFilter f)) := by
  intro h
  let r (a : OmegaOne) : Fin 2 → Space (smallFilter f) := ![iso (a, false), iso (a, true)]
  have hlim : (fun _ ↦ pt) ∈ closure (range r) := by
    refine mem_closure_iff.mpr fun O hO hp ↦ ?_
    obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp hO _ hp
    have hc (i : Fin 2) : (iso ⁻¹' u i : Set (OmegaOne × Bool))ᶜ.Countable :=
      (mem_smallFilter.mp (isOpen_iff.mp (hu i).1 (hu i).2)).countable
    obtain ⟨a, ha⟩ : ∃ a, a ∉ Prod.fst '' ⋃ i, (iso ⁻¹' u i : Set (OmegaOne × Bool))ᶜ := by
      by_contra! h
      exact not_countable_univ (((countable_iUnion hc).image Prod.fst).mono fun a _ ↦ h a)
    have hmem (i : Fin 2) (j : Bool) : iso (a, j) ∈ u i := by
      by_contra hn
      exact ha ⟨(a, j), mem_iUnion.mpr ⟨i, hn⟩, rfl⟩
    refine ⟨r a, hs fun i _ ↦ ?_, mem_range_self a⟩
    fin_cases i
    exacts [hmem 0 false, hmem 1 true]
  obtain ⟨C, hC, hCc, hcl⟩ := h.out _ _ hlim
  obtain ⟨T, hT, rfl⟩ := subset_range_iff_exists_image_eq.mp hC
  have hr : Injective r := fun a b h ↦
    congrArg Prod.fst (Option.some_injective _ (congrFun h 0))
  obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable
    (countable_of_injective_of_countable_image hr.injOn hCc)
  obtain ⟨h, hyh⟩ := exists_gt y
  let W : Set (Space (smallFilter f)) := {x | ∀ a, x = iso (a, f h a) → ¬ a < h}
  have hW : IsOpen W := by
    refine isOpen_iff.mpr fun _ ↦ mem_smallFilter.mpr ⟨{h}, finite_empty.subset ?_⟩
    rintro ⟨a, j⟩ ⟨hd, hG⟩
    refine hd fun b hb hbh ↦ hG h (Finset.mem_singleton_self h) ?_
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some_injective _ hb)
    exact ⟨hbh, rfl⟩
  have hpW : pt ∈ W := fun a ha ↦ (Option.some_ne_none _ ha.symm).elim
  obtain ⟨_, hv, a, haT, rfl⟩ := mem_closure_iff.mp hcl
    ((fun v ↦ v 0) ⁻¹' W ∩ (fun v ↦ v 1) ⁻¹' W)
    ((hW.preimage (continuous_apply 0)).inter (hW.preimage (continuous_apply 1))) ⟨hpW, hpW⟩
  have hah : a < h := (hy haT).trans_lt hyh
  cases hfa : f h a with
  | false => exact hv.1 a (by rw [hfa]; rfl) hah
  | true => exact hv.2 a (by rw [hfa]; rfl) hah

end Family

/-- TBE-OP-3891 fails under the continuum hypothesis: there is a countably tight Sokolov space
whose square is not countably tight. -/
public theorem op3891 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ QagtPartQ2.TkachukSokolovCountablyTightFinitePowers := by
  intro h
  obtain ⟨f, hf⟩ := SplittingFunctions.exists_functions hCH
  refine not_countablyTight_square (h (Space (smallFilter f)) (sokolov (fun d ↦ ?_) fun s hs ↦ ?_)
    (countablyTight hf) 2)
  · exact mem_smallFilter.mpr (by rw [compl_compl]; exact .of_finite (finite_singleton d))
  · exact (mem_smallFilter.mp hs).countable

end TopologyByExample.OpenProblems.Resolved.SquareTightness
