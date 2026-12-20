/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.SparseTwin062

/-!
# The space of ranked supports

A point is the characteristic function of a countable set of labels. A label carries a
countable ordinal and names a point whose support uses labels of strictly lower rank. The
support must be locally finite at every point with an earlier label. This condition is imposed
at the time of admission. Later points can be accumulation points of earlier supports.

The space is Lindelöf. Two applications of countable closure suffice. The first gives finite
simultaneous approximations of tuples by tuples avoiding prescribed finite sets. The second
applies that fact to the finite sets of negative coordinates in basic open covers. No closed
discrete set can witness the D-space property for the assignment requiring absence of the
point's own label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.RankedSupports

/-- A formal label has a rank and countably many children. -/
inductive Label
  | node (r : OmegaOne) (s : Set ℕ) (f : s → Label)

/-- The prescribed countable ordinal. -/
def rank : Label → OmegaOne
  | .node r _ _ => r

/-- The children of a label form the support of the point it represents. -/
def supp : Label → Set Label
  | .node _ _ f => range f

theorem countable_supp (a : Label) : (supp a).Countable := by
  cases a with
  | node _ _ f => exact countable_range f

private theorem realize (S : Set Label) (hs : S.Countable) (r : OmegaOne) :
    ∃ a, rank a = r ∧ supp a = S := by
  by_cases h : S.Nonempty
  · obtain ⟨f, rfl⟩ := hs.exists_eq_range h
    exact ⟨.node r univ (fun i ↦ f i.val), rfl, Set.ext fun _ ↦
      ⟨fun ⟨i, hi⟩ ↦ ⟨i.val, hi⟩, fun ⟨i, hi⟩ ↦ ⟨⟨i, trivial⟩, hi⟩⟩⟩
  rw [not_nonempty_iff_eq_empty.mp h]
  exact ⟨.node r ∅ (fun i ↦ False.elim i.property), rfl, by simp [supp]⟩

open Classical in
/-- Membership as a point of a Cantor cube. -/
def code (a : Label) : Label → Bool := fun i ↦ decide (i ∈ supp a)

@[simp] theorem code_true (a i : Label) : code a i = true ↔ i ∈ supp a := by
  simp [code]

/-- Near the point with label `b`, only finitely many labels of `S` occur. We enlarge
the finite set of coordinates defining the neighbourhood to include these exceptions. -/
def SparseAt (S : Set Label) (b : Label) : Prop :=
  ∃ K : Set Label, K.Finite ∧ ∀ d ∈ S, EqOn (code d) (code b) K → d ∈ K

/-- One stage of the recursion defining valid labels. -/
def step (r : OmegaOne) (prev : ∀ t, t < r → Label → Prop) (a : Label) : Prop :=
  (∀ d ∈ supp a, ∃ h : rank d < r, prev (rank d) h d) ∧
  ∀ b (h : rank b < r), prev (rank b) h b → SparseAt (supp a) b

/-- Admission test at a prescribed rank. -/
def accepted : OmegaOne → Label → Prop :=
  WellFoundedLT.fix step

/-- Each child must be valid and earlier. Local finiteness is checked at *all* earlier
valid labels. -/
def Valid (a : Label) : Prop := accepted (rank a) a

theorem valid_iff (a : Label) : Valid a ↔
    (∀ d ∈ supp a, rank d < rank a ∧ Valid d) ∧
    ∀ b, rank b < rank a → Valid b → SparseAt (supp a) b := by
  change WellFoundedLT.fix step (rank a) a ↔ _
  rw [WellFoundedLT.fix_eq]
  simp only [step, Valid, accepted, exists_prop]

/-- Restricting to fewer children preserves validity without changing the rank. -/
theorem truncate {a : Label} (ha : Valid a) (M : Set Label) :
    ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ Valid b := by
  obtain ⟨b, hr, hb⟩ := realize (supp a ∩ M) ((countable_supp a).mono inter_subset_left) (rank a)
  refine ⟨b, hr, hb, ?_⟩
  rw [valid_iff, hr, hb]
  refine ⟨fun d hd ↦ (valid_iff a).mp ha |>.1 d hd.1, fun c hc hv ↦ ?_⟩
  obtain ⟨K, hk, hs⟩ := ((valid_iff a).mp ha).2 c hc hv
  exact ⟨K, hk, fun d hd ↦ hs d hd.1⟩

/-- The points of the subspace. Different labels may represent the same point. -/
def points : Set (Label → Bool) := code '' {a | Valid a}

/-- The topology is that of pointwise convergence. -/
abbrev Space := ↥points

/-! ### Countable closure -/

/-- Close a countable set under a rule that adds countably many elements per finite set. -/
private theorem countable_hull (f : Set Label → Set Label)
    (hf : ∀ K : Set Label, K.Finite → (f K).Countable) :
    ∃ M : Set Label, M.Countable ∧ ∀ K : Set Label, K.Finite → K ⊆ M → f K ⊆ M := by
  let g (s : Set Label) := s ∪ ⋃ K ∈ {K | K.Finite ∧ K ⊆ s}, f K
  let A : ℕ → Set Label := Nat.rec ∅ (fun _ s ↦ g s)
  have hc (n) : (A n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact ih.union ((countable_ofPred_finite_subset ih).biUnion fun K h ↦ hf K h.1)
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, A n, countable_iUnion hc, fun K hk hsub ↦ ?_⟩
  have aux (s : Set Label) (hs : s.Finite) (h : s ⊆ ⋃ n, A n) : ∃ n, s ⊆ A n := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨0, empty_subset _⟩
    | @insert a s _ _ ih =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (h (mem_insert _ _))
      obtain ⟨m, hm'⟩ := ih (fun _ h' ↦ h (mem_insert_of_mem _ h'))
      exact ⟨max n m, insert_subset ((hm (le_max_left n m)) hn)
        (hm'.trans (hm (le_max_right n m)))⟩
  obtain ⟨n, hn⟩ := aux K hk hsub
  exact fun x hx ↦ mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion ⟨hk, hn⟩ hx)⟩

private theorem finite_witnesses {m : ℕ} (F : Set (Fin m → Label)) (K : Set Label)
    (hk : K.Finite) : ∃ C : Set Label, C.Countable ∧
      ∀ t ∈ F, (∀ i, t i ∉ K) → ∃ u ∈ F, range u ⊆ C ∧
        (∀ i, u i ∉ K) ∧ ∀ i, EqOn (code (u i)) (code (t i)) K := by
  have : Finite K := hk.to_subtype
  let pat (t : Fin m → Label) : Fin m → K → Bool := fun i k ↦ code (t i) k.val
  let T := pat '' {t ∈ F | ∀ i, t i ∉ K}
  have exists_rep (p : T) : ∃ u ∈ F, (∀ i, u i ∉ K) ∧ pat u = p.val := by
    obtain ⟨u, ⟨hu, h⟩, he⟩ := p.property
    exact ⟨u, hu, h, he⟩
  choose u hu hmiss he using exists_rep
  refine ⟨⋃ p, range (u p), countable_iUnion (fun _ ↦ countable_range _), fun t ht h ↦ ?_⟩
  let p : T := ⟨pat t, t, ⟨ht, h⟩, rfl⟩
  refine ⟨u p, hu p, subset_iUnion (fun q ↦ range (u q)) p, hmiss p, fun i k hk' ↦ ?_⟩
  exact congrFun (congrFun (he p) i) ⟨k, hk'⟩

/-- A limit tuple admitting simultaneous approximations in `M`, avoiding any given finite
set of labels. No ordinal bound is lost on restricting each coordinate of the limit. -/
private def Approximates {m : ℕ} (F : Set (Fin m → Label)) (M : Set Label)
    (b : Fin m → Label) : Prop :=
  ∀ K : Set Label, K.Finite → ∃ u ∈ F, range u ⊆ M ∧ (∀ i, u i ∉ K) ∧
    ∀ i, EqOn (code (u i)) (code (b i)) K

private theorem approx_hull {m : ℕ} (F : Set (Fin m → Label)) :
    ∃ M : Set Label, M.Countable ∧ ∀ t ∈ F, (∀ i, t i ∉ M) → (∀ i, Valid (t i)) →
      ∃ b, (∀ i, rank (b i) = rank (t i) ∧ Valid (b i)) ∧ Approximates F M b := by
  choose! f hf hw using finite_witnesses F
  let g (K : Set Label) := f K ∪ ⋃ a ∈ K, supp a
  obtain ⟨M, hM, hcl⟩ := countable_hull g fun K hk ↦
    (hf K hk).union (hk.countable.biUnion fun _ _ ↦ countable_supp _)
  refine ⟨M, hM, fun t ht h hv ↦ ?_⟩
  choose b hr hb hvalid using fun i ↦ truncate (hv i) M
  refine ⟨b, fun i ↦ ⟨hr i, hvalid i⟩, fun K hk ↦ ?_⟩
  obtain ⟨u, hu, huf, hmiss, heq⟩ := hw (K ∩ M) (hk.inter_of_left _)
    t ht (fun i h' ↦ h i h'.2)
  have sub : range u ⊆ M :=
    huf.trans (subset_union_left.trans (hcl _ (hk.inter_of_left _) inter_subset_right))
  refine ⟨u, hu, sub, fun i hi ↦ hmiss i ⟨hi, sub (mem_range_self _)⟩, fun i k hK ↦ ?_⟩
  have hs : supp (u i) ⊆ M := fun j hj ↦
    hcl {u i} (finite_singleton _) (singleton_subset_iff.mpr (sub (mem_range_self _)))
      (Or.inr (mem_biUnion (mem_singleton _) hj))
  apply Bool.eq_iff_iff.mpr
  by_cases hm : k ∈ M
  · rw [heq i (show k ∈ K ∩ M from ⟨hK, hm⟩), code_true, code_true, hb i]
    exact ⟨fun h' ↦ ⟨h', hm⟩, And.left⟩
  rw [code_true, code_true, hb i]
  exact ⟨fun h' ↦ (hm (hs h')).elim, fun h' ↦ (hm h'.2).elim⟩

/-! ### Choosing countably many coordinates for an open cover -/

/-- If a family of allowable tuples avoids the chosen countable set, we can use a
tuple inside it instead, avoiding a prescribed sparse support. The extra labels in
the countable set are the finitely many limits at which sparsity will be used. -/
private theorem tuple_selection {m : ℕ} (F : Set (Fin m → Label)) (L : Set Label)
    (hl : ∀ t ∈ F, ∀ i, Valid (t i) ∧ t i ∈ L)
    (hl' : ∀ a ∈ L, ∀ b, rank b = rank a → b ∈ L) :
    ∃ C : Set Label, C.Countable ∧ ∀ t ∈ F, (∀ i, t i ∉ C) →
      ∀ a, Valid a → (∀ d ∈ C, d ∈ L → rank d < rank a) →
        ∃ u ∈ F, range u ⊆ C ∧ ∀ i, u i ∉ supp a := by
  obtain ⟨M, hM, h⟩ := approx_hull F
  by_cases hex : ∃ t ∈ F, ∀ i, t i ∉ M
  · obtain ⟨t, ht, hm⟩ := hex
    obtain ⟨b, hb, ha⟩ := h t ht hm (fun i ↦ (hl t ht i).1)
    refine ⟨M ∪ range b, hM.union (countable_range _), fun _ _ _ a hv hlt ↦ ?_⟩
    have hs (i) : SparseAt (supp a) (b i) := ((valid_iff a).mp hv).2 _
      (hlt _ (Or.inr (mem_range_self _)) (hl' _ (hl t ht i).2 _ (hb i).1)) (hb i).2
    choose K hk hnear using hs
    obtain ⟨u, hu, hsub, hmiss, he⟩ := ha (⋃ i, K i) (finite_iUnion hk)
    refine ⟨u, hu, hsub.trans subset_union_left, fun i hi ↦ ?_⟩
    exact hmiss i (mem_iUnion.mpr ⟨i, hnear i _ hi ((he i).mono (subset_iUnion K i))⟩)
  exact ⟨M, hM, fun t ht hmiss ↦ (hex ⟨t, ht, hmiss⟩).elim⟩

private abbrev Bound := WithTop OmegaOne

private def bounds (M : Set Label) : Set Bound :=
  insert ⊤ (⋃ a ∈ M, (fun r : OmegaOne ↦ (r : Bound)) '' Iic (rank a))

private theorem countable_bounds {M : Set Label} (hm : M.Countable) : (bounds M).Countable :=
  (hm.biUnion (fun a _ ↦ (OmegaOne.countable_Iic (rank a)).image
    (fun r : OmegaOne ↦ (r : Bound)))).insert _

private theorem pick_bound (M : Set Label) (a : Label) :
    ∃ r ∈ bounds M, ↑(rank a) ≤ r ∧ ∀ d ∈ M, ↑(rank d) < r → rank d < rank a := by
  by_cases h : ∃ d ∈ M, rank a ≤ rank d
  · obtain ⟨d, hd, hle⟩ := h
    exact ⟨↑(rank a), Or.inr (mem_biUnion hd ⟨_, hle, rfl⟩), le_rfl,
      fun _ _ hlt ↦ WithTop.coe_lt_coe.mp hlt⟩
  exact ⟨⊤, Or.inl rfl, le_top, fun d hd _ ↦ lt_of_not_ge fun hle ↦ h ⟨d, hd, hle⟩⟩

variable {ι : Type} (U : ι → Set (Label → Bool))

/-- A cylinder with positive coordinates `P` and negative coordinates `N` refines one
cover member on the indicated initial part of the space. -/
private def Refines (r : Bound) (P N : Set Label) (i : ι) : Prop :=
  ∀ b, Valid b → ↑(rank b) ≤ r → P ⊆ supp b → Disjoint N (supp b) → code b ∈ U i

private def tuples (r : Bound) (P N : Set Label) (m : ℕ) : Set (Fin m → Label) :=
  {t | (∀ j, Valid (t j) ∧ ↑(rank (t j)) < r) ∧
    ∃ i, Refines U r P (N ∪ range t) i}

private theorem tuple_plan (r : Bound) (P N : Set Label) (m : ℕ) :
    ∃ C : Set Label, C.Countable ∧ ∀ t ∈ tuples U r P N m, (∀ j, t j ∉ C) →
      ∀ a, Valid a → (∀ d ∈ C, ↑(rank d) < r → rank d < rank a) →
        ∃ u ∈ tuples U r P N m, range u ⊆ C ∧ ∀ j, u j ∉ supp a := by
  exact tuple_selection _ {d | ↑(rank d) < r} (fun _ h ↦ h.1)
    (fun a h b he ↦ show ↑(rank b) < r from he.symm ▸
      (show ↑(rank a) < r from h))

private def finiteParts (M : Set Label) := {K : Set Label | K.Finite ∧ K ⊆ M}

private theorem cover_hull :
    ∃ M : Set Label, M.Countable ∧ ∀ r ∈ bounds M, ∀ P ∈ finiteParts M,
      ∀ N ∈ finiteParts M, ∀ m, ∀ t ∈ tuples U r P N m, (∀ j, t j ∉ M) →
        ∀ a, Valid a → (∀ d ∈ M, ↑(rank d) < r → rank d < rank a) →
          ∃ u ∈ tuples U r P N m, range u ⊆ M ∧ ∀ j, u j ∉ supp a := by
  choose C hc hs using tuple_plan U
  let f (K : Set Label) :=
    ⋃ r ∈ bounds K, ⋃ P ∈ finiteParts K, ⋃ N ∈ finiteParts K, ⋃ m, C r P N m
  have hf (K : Set Label) (hk : K.Finite) : (f K).Countable := by
    have hp : (finiteParts K).Countable := countable_ofPred_finite_subset hk.countable
    exact (countable_bounds hk.countable).biUnion fun _ _ ↦ hp.biUnion fun _ _ ↦
      hp.biUnion fun _ _ ↦ countable_iUnion (hc _ _ _)
  obtain ⟨M, hm, h⟩ := countable_hull f hf
  refine ⟨M, hm, fun r hr P hp N hn m t ht ht' a hv hlt ↦ ?_⟩
  have hr' : ∃ B ∈ finiteParts M, r ∈ bounds (B ∪ P ∪ N) := by
    rcases hr with htop | hr
    · exact ⟨∅, ⟨finite_empty, empty_subset _⟩, Or.inl htop⟩
    obtain ⟨d, hd, hmem⟩ := mem_iUnion₂.mp hr
    exact ⟨{d}, ⟨finite_singleton _, singleton_subset_iff.mpr hd⟩,
      Or.inr (mem_iUnion₂.mpr ⟨d, Or.inl (Or.inl (mem_singleton _)), hmem⟩)⟩
  obtain ⟨B, hb, hmem⟩ := hr'
  have sub : C r P N m ⊆ M := by
    apply subset_trans _ (h (B ∪ P ∪ N) ((hb.1.union hp.1).union hn.1)
      (union_subset (union_subset hb.2 hp.2) hn.2))
    exact fun _ hx ↦ mem_biUnion hmem (mem_biUnion
      ⟨hp.1, subset_union_right.trans subset_union_left⟩ (mem_biUnion
        ⟨hn.1, subset_union_right⟩ (mem_iUnion.mpr ⟨m, hx⟩)))
  obtain ⟨u, hu, hus, hmiss⟩ := hs r P N m t ht (fun j h' ↦ ht' j (sub h'))
    a hv (fun d hd ↦ hlt d (sub hd))
  exact ⟨u, hu, hus.trans sub, hmiss⟩

private theorem finite_pattern {W : Set (Label → Bool)} (hw : IsOpen W)
    {b : Label} (hb : code b ∈ W) :
    ∃ K : Set Label, K.Finite ∧ ∀ c, EqOn (code c) (code b) K → code c ∈ W := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hw _ hb
  refine ⟨I, I.finite_toSet, fun c he ↦ hsub fun i hi ↦ ?_⟩
  rw [he hi]
  exact (hu i hi).2

private theorem enumerate {S : Set Label} (hs : S.Finite) :
    ∃ (m : ℕ) (t : Fin m → Label), range t = S := by
  have : Fintype S := hs.fintype
  let e := (Fintype.equivFin S).symm
  exact ⟨_, fun i ↦ (e i).val, Set.ext fun d ↦
    ⟨fun ⟨i, he⟩ ↦ he ▸ (e i).property,
      fun hd ↦ ⟨e.symm ⟨d, hd⟩, by simp⟩⟩⟩

private theorem reflected_cylinders (ho : ∀ i, IsOpen (U i)) (hcov : points ⊆ ⋃ i, U i) :
    ∃ M : Set Label, M.Countable ∧ ∀ a, Valid a →
      ∃ r ∈ bounds M, ∃ P ∈ finiteParts M, ∃ N ∈ finiteParts M,
        ↑(rank a) ≤ r ∧ P ⊆ supp a ∧ Disjoint N (supp a) ∧ ∃ i, Refines U r P N i := by
  obtain ⟨M, hm, hcl⟩ := cover_hull U
  refine ⟨M, hm, fun a ha ↦ ?_⟩
  obtain ⟨r, hr, hle, hlt⟩ := pick_bound M a
  obtain ⟨b, _, hb, hv⟩ := truncate ha M
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_image_of_mem code
    (show b ∈ {d | Valid d} from hv)))
  obtain ⟨K, hk, hpat⟩ := finite_pattern (ho i) hi
  let P := K ∩ supp b
  let N := {d ∈ K | d ∉ supp b ∧ Valid d ∧ ↑(rank d) < r}
  have hp : P ∈ finiteParts M :=
    ⟨hk.inter_of_left _, fun _ h ↦ (show _ ∈ supp a ∩ M from hb ▸ h.2).2⟩
  have hn : N.Finite := hk.subset fun _ h ↦ h.1
  have hn' : N ∩ M ∈ finiteParts M := ⟨hn.inter_of_left _, inter_subset_right⟩
  obtain ⟨m, t, ht⟩ := enumerate (S := N \ M) hn.sdiff
  have ht' (j) : t j ∈ N \ M := ht ▸ mem_range_self j
  have hfamily : t ∈ tuples U r P (N ∩ M) m := by
    refine ⟨fun j ↦ (ht' j).1.2.2, i, fun c hc hcr hpc hnc ↦ hpat c ?_⟩
    intro d hd
    apply Bool.eq_iff_iff.mpr
    rw [code_true, code_true]
    refine ⟨fun hdc ↦ ?_, fun hdb ↦ hpc ⟨hd, hdb⟩⟩
    by_contra hdb
    obtain ⟨hdc', hvd⟩ := ((valid_iff c).mp hc).1 d hdc
    have hdn : d ∈ N := ⟨hd, hdb, hvd, (WithTop.coe_lt_coe.mpr hdc').trans_le hcr⟩
    refine Set.disjoint_left.mp hnc ?_ hdc
    rw [ht]
    by_cases hdm : d ∈ M
    · exact Or.inl ⟨hdn, hdm⟩
    exact Or.inr ⟨hdn, hdm⟩
  obtain ⟨u, hu, hsub, hmiss⟩ := hcl r hr P hp _ hn' m t hfamily (fun j ↦ (ht' j).2)
    a ha hlt
  refine ⟨r, hr, P, hp, (N ∩ M) ∪ range u, ⟨hn'.1.union (finite_range u),
    union_subset hn'.2 hsub⟩, hle, fun _ h ↦ ?_, Set.disjoint_left.mpr ?_, hu.2⟩
  · exact (show _ ∈ supp a ∩ M from hb ▸ h.2).1
  rintro d (⟨hd, hm'⟩ | ⟨j, rfl⟩) hda
  · exact hd.2.1 (hb.symm ▸ (show d ∈ supp a ∩ M from ⟨hda, hm'⟩))
  exact hmiss j hda

/-- Each open cover of the space has a countable subcover. -/
theorem lindelof : LindelofSpace Space := by
  apply isLindelof_iff_lindelofSpace.mp
  apply isLindelof_iff_countable_subcover.mpr
  intro ι V ho hcov
  obtain ⟨M, hm, h⟩ := reflected_cylinders V ho hcov
  have hp : (finiteParts M).Countable := countable_ofPred_finite_subset hm
  have : Countable (finiteParts M) := hp.to_subtype
  have : Countable (bounds M) := (countable_bounds hm).to_subtype
  let T := {t : bounds M × finiteParts M × finiteParts M |
    ∃ i, Refines V t.1.val t.2.1.val t.2.2.val i}
  choose i hi using fun t : T ↦ t.property
  refine ⟨range i, countable_range _, ?_⟩
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨r, hr, P, hP, N, hN, hle, hsub, hmiss, hex⟩ := h a ha
  let t : T := ⟨(⟨r, hr⟩, ⟨P, hP⟩, ⟨N, hN⟩), hex⟩
  exact mem_iUnion₂.mpr ⟨i t, mem_range_self _, hi t a ha hle hsub hmiss⟩

/-- Complete regularity is inherited from the Cantor cube. -/
theorem completelyRegular : CompletelyRegularSpace Space := inferInstance

/-- Subspaces of the Cantor cube are zero-dimensional. -/
theorem zeroDimensional : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

/-! ### The diagonal neighbourhood assignment -/

private theorem represented (x : Space) : ∃ d, Valid d ∧ code d = x.val := x.property

private def rep (x : Space) : Label := (represented x).choose

private theorem rep_valid (x : Space) : Valid (rep x) := (represented x).choose_spec.1

private theorem rep_code (x : Space) : code (rep x) = x.val := (represented x).choose_spec.2

private theorem sparse_closed_discrete {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D)
    (b : Label) (hb : Valid b) : SparseAt (rep '' D) b := by
  let x : Space := ⟨code b, b, hb, rfl⟩
  have aux : ∃ V : Set Space, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ D, y ∈ V → y = x := by
    by_cases hx : x ∈ D
    · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      have hmem : x ∈ V ∩ D := he.symm ▸ mem_singleton x
      exact ⟨V, hv, hmem.1, fun y hy hyv ↦
        mem_singleton_iff.mp (he ▸ (show y ∈ V ∩ D from ⟨hyv, hy⟩))⟩
    exact ⟨Dᶜ, hc.isOpen_compl, hx, fun y hy h ↦ (h hy).elim⟩
  obtain ⟨V, hv, hx, hiso⟩ := aux
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hv
  rw [← he] at hx hiso
  obtain ⟨K, hk, hpat⟩ := finite_pattern hw (b := b) hx
  refine ⟨insert (rep x) K, hk.insert _, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ h
  have hyw := hpat _ (h.mono (subset_insert _ _))
  rw [rep_code] at hyw
  exact Or.inl (congrArg rep (hiso y hy hyw))

/-- A closed discrete set gives a point supported precisely on its chosen representatives. -/
private theorem diagonal {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ a, Valid a ∧ supp a = rep '' D := by
  have : LindelofSpace Space := lindelof
  have hs := (hc.isLindelof.countable_of_isDiscrete hd).image rep
  obtain ⟨s, hs'⟩ := OmegaOne.bddAbove_of_countable (hs.image rank)
  obtain ⟨r, hr⟩ := exists_gt s
  obtain ⟨a, ha, he⟩ := realize (rep '' D) hs r
  refine ⟨a, ?_, he⟩
  rw [valid_iff, he, ha]
  refine ⟨?_, fun b _ hb ↦ sparse_closed_discrete hc hd b hb⟩
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨(hs' (mem_image_of_mem _ (mem_image_of_mem _ hx))).trans_lt hr, rep_valid x⟩

/-- A point's own label is absent from its support. The corresponding open sets
cannot cover the space when indexed by a closed discrete subset. -/
theorem not_vanDouwenDSpace : ¬VanDouwenDSpace Space := by
  intro h
  let N (x : Space) := {y : Space | y.val (rep x) ≠ true}
  have hN (x) : x ∈ N x ∧ IsOpen (N x) := by
    constructor
    · intro hx
      have hm : code (rep x) (rep x) = true := by rwa [rep_code]
      exact (lt_irrefl _) (((valid_iff _).mp (rep_valid x)).1 _ ((code_true _ _).mp hm)).1
    · have hf : Continuous (fun y : Space ↦ y.val (rep x)) :=
        (continuous_apply (rep x)).comp continuous_subtypeVal
      exact (isOpen_discrete ({true}ᶜ : Set Bool)).preimage hf
  obtain ⟨D, hc, hd, hcover⟩ := h N hN
  obtain ⟨a, hv, he⟩ := diagonal hc hd
  let y : Space := ⟨code a, a, hv, rfl⟩
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, N x by rw [hcover]; trivial)
  exact hm ((code_true a _).mpr (he.symm ▸ mem_image_of_mem rep hx))

/-- In particular the space contains the point of empty support. -/
theorem nonempty : Nonempty Space := by
  obtain ⟨a, hv, _⟩ := diagonal isClosed_empty finite_empty.isDiscrete
  exact ⟨⟨code a, a, hv, rfl⟩⟩

/-- There are points with different supports. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨x⟩ := nonempty
  obtain ⟨a, hv, he⟩ := diagonal isClosed_singleton (finite_singleton x).isDiscrete
  refine ⟨x, ⟨code a, a, hv, rfl⟩, fun h ↦ ?_⟩
  have heq : code (rep x) = code a := (rep_code x).trans (congrArg Subtype.val h)
  have hm : rep x ∈ supp (rep x) := by
    rw [← code_true, heq, code_true, he]
    exact mem_image_of_mem rep (mem_singleton _)
  exact lt_irrefl _ (((valid_iff _).mp (rep_valid x)).1 _ hm).1

end TopologyByExample.RankedSupports
