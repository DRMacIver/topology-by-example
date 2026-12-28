/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSpace
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Topology.Separation.SeparatedNhds

/-!
# The square of the space of a splitting

Let `X` be the compact space obtained from the Cantor set by splitting the points of a Luzin
sequence for pairs, as in the previous files. We prove that `X × X` is completely normal and that
all discrete subspaces of `X × X` are countable.

If `H` and `K` are separated subsets of the square, then `H` is covered by countably many open
sets whose closures do not meet `K`. This is clear for the part of `H` in the hereditarily
Lindelöf part of the square. For the pairs `(pt β s, pt β !s)` in `H`, all but countably many `β`
have the following two properties. First, `(x β, x β)` is not in the closure of the projection of
the part of `K` off the diagonal; otherwise the pair would be in the closure of `K`, by the
accumulation property of the splitting. Second, `x β` is in the interior of the closure of the set
of all such points, and `K` has no points of the diagonal over this interior, since these are in
the closure of `H`. So `x β` has a neighbourhood in a countable base of the Cantor set such that
the square of its preimage does not meet `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set PiNat Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor.Splitting

variable {S : Splitting}

variable (S) in
/-- The pairs of different points in one fibre. -/
def tw (s : Bool) (β : OmegaOne) : S.Space × S.Space := (pt S β s, pt S β (!s))

/-- A countable set of ordinals in a sequence of sets with at most one element is bounded. -/
theorem exists_bound_of_subsingleton (A : ℕ → Set OmegaOne) (hA : ∀ n, (A n).Subsingleton) :
    ∃ b, ∀ n, ∀ η ∈ A n, η ≤ b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n ↦ (hA n).finite.countable)
  exact ⟨b, fun n η hη ↦ hb (mem_iUnion.2 ⟨n, hη⟩)⟩

/-- **Accumulation.** If the projections of a sequence of pairs of different points accumulate at
`(x β, x β)`, then the pairs accumulate at the pairs over `x β`, for all large `β`. -/
theorem exists_accumulation (F : ℕ → S.Space × S.Space) (hF : ∀ n, (F n).1 ≠ (F n).2) :
    ∃ ξ, ∀ β, ξ ≤ β → (S.x β, S.x β) ∈ closure (range fun n ↦ (pr (F n).1, pr (F n).2)) →
      ∀ s, tw S s β ∈ closure (range F) := by
  have hsub (g : ℕ → Q) (n : ℕ) : {η | g n = S.x η}.Subsingleton :=
    fun a ha b hb ↦ S.inj (ha.symm.trans hb)
  obtain ⟨b₁, hb₁⟩ := exists_bound_of_subsingleton _ (hsub fun n ↦ pr (F n).1)
  obtain ⟨b₂, hb₂⟩ := exists_bound_of_subsingleton _ (hsub fun n ↦ pr (F n).2)
  obtain ⟨ξ, hξ⟩ := S.acc F
  refine ⟨max ξ (Order.succ (max b₁ b₂)), fun β hβ hcl s ↦ ?_⟩
  have hb : max b₁ b₂ < β := Order.succ_le_iff.1 ((le_max_right _ _).trans hβ)
  have hv : Valid (x := S.x) β F := by
    refine ⟨fun n ↦ ⟨hF n, fun h ↦ ?_, fun h ↦ ?_, fun η h _ ↦ ?_⟩, fun k ↦ ?_⟩
    · exact ((hb₁ n β h).trans (le_max_left b₁ b₂)).not_gt hb
    · exact ((hb₂ n β h).trans (le_max_right b₁ b₂)).not_gt hb
    · exact ((hb₁ n η h).trans (le_max_left b₁ b₂)).trans_lt hb
    · have ho : IsOpen (cylinder (S.x β) k ×ˢ cylinder (S.x β) k) :=
        (isOpen_cylinder (fun _ : ℕ ↦ Bool) _ _).prod (isOpen_cylinder (fun _ : ℕ ↦ Bool) _ _)
      obtain ⟨_, h, n, rfl⟩ := mem_closure_iff.1 hcl _ ho
        ⟨self_mem_cylinder _ _, self_mem_cylinder _ _⟩
      exact ⟨n, h⟩
  refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
  obtain ⟨⟨k₁, k₂⟩, -, hk⟩ :=
    ((hasBasis (pt S β s)).prod_nhds (hasBasis (pt S β (!s)))).mem_iff.1 hU
  obtain ⟨n, h₁, h₂, h₃, h₄⟩ := hξ β ((le_max_left _ _).trans hβ) hv s (!s) (max k₁ k₂)
  exact ⟨F n, hk ⟨mem_ball_pt.2 ⟨h₃, cylinder_anti _ (le_max_left _ _) h₁⟩,
    mem_ball_pt.2 ⟨h₄, cylinder_anti _ (le_max_right _ _) h₂⟩⟩, n, rfl⟩

/-- A subset of a second countable space is contained in the closure of a sequence of its
points. -/
theorem exists_seq_dense {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] {A : Set Y}
    (hA : A.Nonempty) : ∃ u : ℕ → Y, (∀ n, u n ∈ A) ∧ A ⊆ closure (range u) := by
  have := hA.to_subtype
  obtain ⟨u, hu⟩ := exists_dense_seq A
  refine ⟨fun n ↦ u n, fun n ↦ (u n).property, fun a ha ↦ ?_⟩
  have h := image_closure_subset_closure_image continuous_subtypeVal
    ⟨(⟨a, ha⟩ : A), hu _, rfl⟩
  rwa [← range_comp] at h

/-- All discrete subspaces of the square are countable. -/
theorem countable_of_isDiscrete {E : Set (S.Space × S.Space)} (hE : IsDiscrete E) :
    E.Countable := by
  have hE' : ∀ p : E, ∃ U : Set (S.Space × S.Space), IsOpen U ∧ U ∩ E = {p.val} :=
    fun p ↦ isDiscrete_iff_forall_mem_exists_isOpen.1 hE p p.property
  choose U hU hUE using hE'
  have hmem (p : E) : p.val ∈ U p := by
    have : p.val ∈ U p ∩ E := by rw [hUE]; rfl
    exact this.1
  have huniq (p q : E) (h : q.val ∈ U p) : q = p := by
    have : q.val ∈ U p ∩ E := ⟨h, q.property⟩
    rw [hUE] at this
    exact Subtype.ext this
  have hfib (s : Bool) : {β | tw S s β ∈ E}.Countable := by
    by_contra hI
    set I := {β | tw S s β ∈ E}
    obtain ⟨u, huA, hu⟩ := exists_seq_dense (A := S.x '' I)
      ((ne_empty_iff_nonempty.1 fun h ↦ hI (by rw [h]; exact countable_empty)).image _)
    choose v hvI hv using huA
    obtain ⟨ξ, hξ⟩ := exists_accumulation (fun n ↦ tw S s (v n)) fun n h ↦ by
      have := (pt_mem_iff (S := S) (v n) s).symm.trans
        ((iff_of_eq (congrArg (· ∈ CC S (v n)) h)).trans (pt_mem_iff (v n) (!s)))
      cases s <;> simp at this
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range v)
    obtain ⟨β, hβI, hβ⟩ : ∃ β ∈ I, max ξ b < β := by
      by_contra! h
      exact hI ((OmegaOne.countable_Iic (max ξ b)).mono fun β hβ ↦ h β hβ)
    have hcl : (S.x β, S.x β) ∈ closure (range fun n ↦ (S.x (v n), S.x (v n))) := by
      have h := image_closure_subset_closure_image
        (f := fun y : Q ↦ (y, y)) (continuous_id.prodMk continuous_id) ⟨_, hu ⟨β, hβI, rfl⟩, rfl⟩
      rw [← range_comp] at h
      have heq : (fun n ↦ (S.x (v n), S.x (v n))) = (fun y : Q ↦ (y, y)) ∘ u :=
        funext fun n ↦ by simp [hv]
      rw [heq]
      exact h
    obtain ⟨_, hq, n, rfl⟩ := mem_closure_iff.1 (hξ β ((le_max_left _ _).trans hβ.le) hcl s)
      (U ⟨_, hβI⟩) (hU _) (hmem ⟨_, hβI⟩)
    have h := huniq ⟨_, hβI⟩ ⟨_, hvI n⟩ hq
    have h' : S.x (v n) = S.x β := congrArg (fun p : E ↦ pr p.val.1) h
    exact (((hb (mem_range_self n)).trans (le_max_right _ _)).trans_lt hβ).ne (S.inj h')
  obtain ⟨t, ht, hts⟩ := exists_countable_square U hU
  refine (((ht.image Subtype.val).union ((hfib true).image (tw S true))).union
    ((hfib false).image (tw S false))).mono fun p hp ↦ ?_
  rcases hts ⟨p, hp⟩ p (hmem ⟨p, hp⟩) with ⟨hne, heq⟩ | h
  · obtain ⟨β, i, h₁, h₂⟩ := exists_eq_pt_of_ne hne heq
    obtain rfl : p = tw S i β := Prod.ext h₁ h₂
    cases i
    · exact Or.inr ⟨β, hp, rfl⟩
    · exact Or.inl (Or.inr ⟨β, hp, rfl⟩)
  · obtain ⟨q, hq, h⟩ := mem_iUnion₂.1 h
    exact Or.inl (Or.inl ⟨q, hq, (congrArg Subtype.val (huniq q ⟨p, hp⟩ h)).symm⟩)

instance : CountableSpread (S.Space × S.Space) := ⟨fun _ h ↦ countable_of_isDiscrete h⟩

/-- Open sets with closures disjoint from `K`. -/
def Off (K : Set (S.Space × S.Space)) : Set (Set (S.Space × S.Space)) :=
  {O | IsOpen O ∧ Disjoint (closure O) K}

theorem exists_off {K : Set (S.Space × S.Space)} {p : S.Space × S.Space} (hp : p ∉ closure K) :
    ∃ O ∈ Off K, p ∈ O := by
  obtain ⟨t, ht, htc, htK⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds hp)
  refine ⟨interior t, ⟨isOpen_interior, ?_⟩, mem_interior_iff_mem_nhds.2 ht⟩
  exact Set.disjoint_left.2 fun q hq hqK ↦
    htK (closure_minimal interior_subset htc hq) (subset_closure hqK)

/-- The part of the square over the pairs in one fibre. -/
theorem exists_cover_tw {H K : Set (S.Space × S.Space)} (h₁ : Disjoint (closure H) K)
    (h₂ : Disjoint H (closure K)) (s : Bool) :
    ∃ 𝒪 ⊆ Off K, 𝒪.Countable ∧ ∀ β, tw S s β ∈ H → tw S s β ∈ ⋃₀ 𝒪 := by
  set I := {β | tw S s β ∈ H}
  let A : Set (Q × Q) := (fun p ↦ (pr p.1, pr p.2)) '' {p ∈ K | p.1 ≠ p.2}
  -- the part of `K` off the diagonal
  obtain ⟨ξ₁, hξ₁⟩ : ∃ ξ, ∀ β ∈ I, ξ ≤ β → (S.x β, S.x β) ∉ closure A := by
    rcases A.eq_empty_or_nonempty with hA | hA
    · exact ⟨⊥, by simp [hA]⟩
    obtain ⟨u, huA, hu⟩ := exists_seq_dense hA
    choose F hFK hF using huA
    obtain ⟨ξ, hξ⟩ := exists_accumulation F fun n ↦ (hFK n).2
    refine ⟨ξ, fun β hβI hβ hcl ↦ Set.disjoint_left.1 h₂ hβI ?_⟩
    have hcl' : (S.x β, S.x β) ∈ closure (range fun n ↦ (pr (F n).1, pr (F n).2)) := by
      have h := closure_minimal hu isClosed_closure hcl
      rw [show (fun n ↦ (pr (F n).1, pr (F n).2)) = u from funext hF]
      exact h
    exact closure_mono (range_subset_iff.2 fun n ↦ (hFK n).1) (hξ β hβ hcl' s)
  -- the part of `K` on the diagonal
  let E : Set Q := closure (S.x '' I)
  obtain ⟨ξ₂, hξ₂⟩ : ∃ ξ, ∀ β ∈ I, ξ ≤ β → S.x β ∈ interior E := by
    obtain ⟨ξ, hξ⟩ := S.exists_tail (isClosed_closure.isOpen_compl.union
      isClosed_closure.isOpen_compl) (dense_union_exterior Eᶜ)
    refine ⟨ξ, fun β hβI hβ ↦ ?_⟩
    rcases hξ β hβ with h | h
    · exact (h (subset_closure ⟨β, hβI, rfl⟩)).elim
    · rwa [← interior_eq_compl_closure_compl] at h
  have hdiag (q : S.Space) (hq : (q, q) ∈ K) : pr q ∉ interior E := by
    intro hqE
    refine Set.disjoint_left.1 h₁ (mem_closure_iff.2 fun O hO hqO ↦ ?_) hq
    obtain ⟨B, B', hB, hB', hqB, hqB', hBO⟩ := isOpen_prod_iff.1 hO q q hqO
    obtain ⟨W, hW, ⟨w, hw⟩, hWB⟩ := exists_preimage_subset
      ((hB.inter hB').inter (isOpen_interior.preimage continuous_pr)) ⟨q, ⟨hqB, hqB'⟩, hqE⟩
    obtain ⟨t, rfl⟩ := surjective_pr (S := S) w
    obtain ⟨_, hηW, η, hη, rfl⟩ := mem_closure_iff.1 (interior_subset (hWB hw).2) W hW hw
    exact ⟨tw S s η, hBO ⟨(hWB (a := pt S η s) hηW).1.1, (hWB (a := pt S η (!s)) hηW).1.2⟩, hη⟩
  -- the countable family
  choose! g hgO hg using fun β (hβ : β ∈ I) ↦ exists_off (Set.disjoint_left.1 h₂ hβ)
  let sq (B : Set Q) : Set (S.Space × S.Space) := (pr ⁻¹' B) ×ˢ (pr ⁻¹' B)
  refine ⟨(sq '' {B ∈ countableBasis Q | sq B ∈ Off K}) ∪ g '' (I ∩ Iic (max ξ₁ ξ₂)), ?_, ?_, ?_⟩
  · rintro O (⟨B, hB, rfl⟩ | ⟨β, hβ, rfl⟩)
    · exact hB.2
    · exact hgO β hβ.1
  · exact (((countable_countableBasis Q).mono (sep_subset _ _)).image _).union
      (((OmegaOne.countable_Iic _).mono inter_subset_right).image _)
  · intro β hβ
    rcases le_or_gt β (max ξ₁ ξ₂) with hle | hlt
    · exact ⟨g β, Or.inr ⟨β, ⟨hβ, hle⟩, rfl⟩, hg β hβ⟩
    have hA := hξ₁ β hβ ((le_max_left _ _).trans hlt.le)
    have hE := hξ₂ β hβ ((le_max_right _ _).trans hlt.le)
    obtain ⟨V, V', hV, hV', hxV, hxV', hVA⟩ :=
      isOpen_prod_iff.1 isClosed_closure.isOpen_compl (S.x β) (S.x β) hA
    obtain ⟨B, hB, hxB, hBV⟩ := (isBasis_countableBasis Q).exists_closure_subset
      (((hV.inter hV').inter isOpen_interior).mem_nhds ⟨⟨hxV, hxV'⟩, hE⟩)
    have hBo : IsOpen B := isOpen_of_mem_countableBasis hB
    refine ⟨sq B, Or.inl ⟨B, ⟨hB, (hBo.preimage continuous_pr).prod
      (hBo.preimage continuous_pr), ?_⟩, rfl⟩, hxB, hxB⟩
    refine Set.disjoint_left.2 ?_
    rintro ⟨p, q⟩ hpq hK
    have hsub : closure (sq B) ⊆ (pr ⁻¹' closure B) ×ˢ (pr ⁻¹' closure B) :=
      closure_minimal (prod_mono (preimage_mono subset_closure) (preimage_mono subset_closure))
        ((isClosed_closure.preimage continuous_pr).prod (isClosed_closure.preimage continuous_pr))
    obtain ⟨hp, hq⟩ := hsub hpq
    by_cases hne : p = q
    · subst hne
      exact hdiag p hK (hBV hp).2
    · exact hVA (a := (pr p, pr q)) ⟨(hBV hp).1.1, (hBV hq).1.2⟩
        (subset_closure ⟨(p, q), ⟨hK, hne⟩, rfl⟩)

/-- A set separated from `K` is covered by countably many open sets with closures disjoint from
`K`. -/
theorem hasSeparatingCover {H K : Set (S.Space × S.Space)} (h₁ : Disjoint (closure H) K)
    (h₂ : Disjoint H (closure K)) : HasSeparatingCover H K := by
  obtain ⟨t, ht, hts⟩ := exists_countable_square (fun O : Off K ↦ O.val) fun O ↦ O.property.1
  obtain ⟨𝒪₁, h𝒪₁, hc₁, hcov₁⟩ := exists_cover_tw h₁ h₂ true
  obtain ⟨𝒪₂, h𝒪₂, hc₂, hcov₂⟩ := exists_cover_tw h₁ h₂ false
  have hoff : ∅ ∈ Off K := ⟨isOpen_empty, by simp⟩
  obtain ⟨u, hu⟩ := (((ht.image Subtype.val).union (hc₁.union hc₂)).insert ∅).exists_eq_range
    (insert_nonempty _ _)
  refine ⟨u, fun p hp ↦ ?_, fun n ↦ ?_⟩
  · have hcov : ∃ O ∈ insert ∅ ((Subtype.val '' t) ∪ (𝒪₁ ∪ 𝒪₂)), p ∈ O := by
      obtain ⟨O, hO, hpO⟩ := exists_off (Set.disjoint_left.1 h₂ hp)
      rcases hts ⟨O, hO⟩ p hpO with ⟨hne, heq⟩ | h
      · obtain ⟨β, i, h₁, h₂⟩ := exists_eq_pt_of_ne hne heq
        obtain rfl : p = tw S i β := Prod.ext h₁ h₂
        cases i
        · obtain ⟨O, hO, h⟩ := hcov₂ β hp
          exact ⟨O, Or.inr (Or.inr (Or.inr hO)), h⟩
        · obtain ⟨O, hO, h⟩ := hcov₁ β hp
          exact ⟨O, Or.inr (Or.inr (Or.inl hO)), h⟩
      · obtain ⟨O, hO, h⟩ := mem_iUnion₂.1 h
        exact ⟨O, Or.inr (Or.inl ⟨O, hO, rfl⟩), h⟩
    obtain ⟨O, hO, h⟩ := hcov
    obtain ⟨n, rfl⟩ : O ∈ range u := hu ▸ hO
    exact mem_iUnion.2 ⟨n, h⟩
  · have hn : u n ∈ insert ∅ ((Subtype.val '' t) ∪ (𝒪₁ ∪ 𝒪₂)) := hu ▸ mem_range_self n
    rcases hn with h | ⟨O, -, h⟩ | h | h
    · rw [h]
      exact hoff
    · rw [← h]
      exact O.property
    · exact h𝒪₁ h
    · exact h𝒪₂ h

/-- **The square is completely normal.** -/
instance : CompletelyNormalSpace (S.Space × S.Space) := by
  refine ⟨fun H K h₁ h₂ ↦ separatedNhds_iff_disjoint.1
    (hasSeparatingCovers_iff_separatedNhds.1 ⟨hasSeparatingCover h₁ h₂, ?_⟩)⟩
  exact hasSeparatingCover h₂.symm h₁.symm

end TopologyByExample.OpenProblems.Resolved.SplitCantor.Splitting
