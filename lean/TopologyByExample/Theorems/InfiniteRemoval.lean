/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions

/-!
# Infinite removal from a prescribed set

We use disjoint open sides covering the complement of a deletion.
Thinning stabilizes the possibility of prescribing finite unions of
basic opens on the two sides. Keeping one nonempty open on each side
allows us to compare just two deletions at a time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample
namespace InfiniteRemoval

variable {X : Type*}

/-- Thin an infinite set for countably many upward closed tests. Each test that succeeds
on the result still succeeds on every infinite subset with a fixed finite set restored. -/
theorem exists_infinite_stable_subset {ι : Type*} [Countable ι] [Nonempty ι]
    (p : ι → Set X → Prop) (hp : ∀ i, Monotone (p i)) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ ∀ i, p i B →
      ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → p i (F ∪ E) := by
  classical
  obtain ⟨e, he⟩ := (Set.countable_univ (α := ι)).exists_eq_range univ_nonempty
  let S := {s : Set X × Set X // s.1.Finite ∧ s.2.Infinite ∧ Disjoint s.1 s.2}
  have step (n : ℕ) (s : S) : ∃ t : S, s.val.1 ⊂ t.val.1 ∧
      t.val.1 ∪ t.val.2 ⊆ s.val.1 ∪ s.val.2 ∧
      (p (e n) (t.val.1 ∪ t.val.2) →
        ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
    obtain ⟨N, hN, hi, hh⟩ : ∃ N ⊆ s.val.2, N.Infinite ∧
        (p (e n) (s.val.1 ∪ N) → ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)) := by
      by_cases h : ∀ E ⊆ s.val.2, E.Infinite → p (e n) (s.val.1 ∪ E)
      · exact ⟨_, Subset.rfl, s.property.2.1, fun _ ↦ h⟩
      push Not at h
      obtain ⟨N, hn, hi, hno⟩ := h
      exact ⟨N, hn, hi, fun h ↦ (hno h).elim⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    have hxf : x ∉ s.val.1 := fun h ↦ disjoint_left.mp s.property.2.2 h (hN hx)
    have hd := disjoint_left.mp s.property.2.2
    refine ⟨⟨(insert x s.val.1, N \ {x}), s.property.1.insert x, hi.sdiff (finite_singleton x),
      disjoint_left.mpr ?_⟩, ?_, ?_, ?_⟩
    · simp only [mem_insert_iff, Set.mem_sdiff, mem_singleton_iff]
      grind
    · exact ssubset_insert hxf
    · change insert x s.val.1 ∪ (N \ {x}) ⊆ _
      grind
    · change p _ (insert x s.val.1 ∪ (N \ {x})) → _
      rw [show insert x s.val.1 ∪ (N \ {x}) = s.val.1 ∪ N by grind]
      exact hh
  choose nextStage hn using step
  let s : ℕ → S := Nat.rec ⟨(∅, A), finite_empty, hA, by simp⟩ nextStage
  let F (n : ℕ) := (s n).val.1
  let M (n : ℕ) := (s n).val.2
  have hF : StrictMono F := strictMono_nat_of_lt_succ fun n ↦ (hn n (s n)).1
  have hM : Antitone fun n ↦ F n ∪ M n :=
    antitone_nat_of_succ_le fun n ↦ (hn n (s n)).2.1
  let B := ⋃ n, F n
  have hB (m : ℕ) : B ⊆ F m ∪ M m := by
    apply iUnion_subset
    intro n
    rcases le_total n m with h | h
    · exact (hF.monotone h).trans subset_union_left
    · exact subset_union_left.trans (hM h)
  have hfi (i : ℕ) : (F i).Finite := (s i).property.1
  have hfB (i : ℕ) : F i ⊆ B := subset_iUnion F i
  refine ⟨B, ?_, countable_iUnion fun n ↦ (hfi n).countable, ?_, ?_⟩
  · simpa [F, M, s] using hB 0
  · intro hfin
    exact (infinite_range_of_injective hF.injective)
      (hfin.powerset.subset (range_subset_iff.mpr hfB))
  · intro i hi
    obtain ⟨n, rfl⟩ := show i ∈ range e from he ▸ mem_univ i
    refine ⟨F n, hfB n, hfi n, fun E hE hEi ↦ ?_⟩
    have hsub : E \ F n ⊆ M n := by have := (hE.trans (hB n)); grind
    have hv := (hn n (s n)).2.2 (hp _ (hB (n + 1)) hi) _ hsub (hEi.sdiff (hfi n))
    exact hp _ (union_subset_union_right _ sdiff_subset) hv

private theorem splitInfinite {A : Set X} (h : A.Infinite) :
    ∃ E ⊆ A, ∃ G ⊆ A, E.Infinite ∧ G.Infinite ∧ Disjoint E G := by
  let f (n : ℕ) : X := h.natEmbedding A n
  have hi : Function.Injective f := Subtype.val_injective.comp (h.natEmbedding A).injective
  have hf (n : ℕ) : f n ∈ A := (h.natEmbedding A n).property
  refine ⟨range (fun n ↦ f (2 * n)), range_subset_iff.mpr fun _ ↦ hf _,
    range (fun n ↦ f (2 * n + 1)), range_subset_iff.mpr fun _ ↦ hf _,
    infinite_range_of_injective ?_, infinite_range_of_injective ?_, disjoint_left.mpr ?_⟩
  · intro i j hij
    have := hi hij
    omega
  · intro i j hij
    have := hi hij
    omega
  · rintro _ ⟨i, rfl⟩ ⟨j, hij⟩
    have := hi hij
    omega

variable [TopologicalSpace X]

/-- Two disjoint open sides whose union misses at most the specified deletion. -/
private structure Cut (D U V : Set X) : Prop where
  left : IsOpen U
  right : IsOpen V
  disj : Disjoint U V
  cover : Dᶜ ⊆ U ∪ V

private def Allows (U V D : Set X) : Prop :=
  ∃ P R, Cut D P R ∧ U ⊆ P ∧ V ⊆ R

private theorem allows_mono (U V : Set X) : Monotone (Allows U V) := by
  rintro D E h ⟨P, R, hc, hP, hR⟩
  exact ⟨P, R, { hc with cover := (compl_subset_compl.mpr h).trans hc.cover }, hP, hR⟩

private theorem noCut (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {D P R : Set X} (hd : D.Finite) (hc : Cut D P R) (hp : P.Nonempty) (hr : R.Nonempty) :
    False := by
  have he : (P ∪ R)ᶜ ⊆ D := compl_subset_comm.mp hc.cover
  have ht := hf _ (hd.subset he)
  rw [compl_compl] at ht
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hr
  obtain ⟨z, _, hz, hz'⟩ := ht P R hc.left hc.right Subset.rfl
    ⟨x, Or.inl hx, hx⟩ ⟨y, Or.inr hy, hy⟩
  exact disjoint_left.mp hc.disj hz hz'

private def Stable (B U V : Set X) : Prop :=
  Allows U V B → ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, E.Infinite → Allows U V (F ∪ E)

/-- Cuts with almost disjoint deletions that obey the same two prescriptions must
disagree somewhere, or their union would give a cut after finite deletion. -/
private theorem discrepancy (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B U V : Set X} (hi : B.Infinite) (hs : Stable B U V) (ha : Allows U V B)
    (hu : U.Nonempty) (hv : V.Nonempty) :
    ∃ H K, Cut B H K ∧ H.Nonempty ∧ U ∪ V ⊆ K := by
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite hi
  obtain ⟨P, R, hpr, hup, hvr⟩ := h E hE hei
  obtain ⟨Q, S, hqs, huq, hvs⟩ := h G hG hgi
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  refine ⟨P ∩ S ∪ R ∩ Q, P ∩ Q ∪ R ∩ S,
    ⟨(hpr.left.inter hqs.right).union (hpr.right.inter hqs.left),
     (hpr.left.inter hqs.left).union (hpr.right.inter hqs.right),
     disjoint_left.mpr (by grind), by
       intro x hx
       have hP := h₁ (show x ∈ (F ∪ E)ᶜ from fun h ↦ hx (union_subset hF hE h))
       have hQ := h₂ (show x ∈ (F ∪ G)ᶜ from fun h ↦ hx (union_subset hF hG h))
       exact hP.elim (fun p ↦ hQ.elim (fun q ↦ .inr (.inl ⟨p, q⟩))
         (fun s ↦ .inl (.inl ⟨p, s⟩))) (fun r ↦ hQ.elim (fun q ↦ .inl (.inr ⟨r, q⟩))
         (fun s ↦ .inr (.inr ⟨r, s⟩)))⟩, ?_, union_subset_union (subset_inter hup huq)
           (subset_inter hvr hvs)⟩
  by_contra hn
  rw [Set.not_nonempty_iff_eq_empty] at hn
  exact noCut hf hfin (P := P ∪ Q) (R := R ∪ S)
    ⟨hpr.left.union hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by
        rintro x (p | q) (r | s)
        · exact h₃ p r
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inl ⟨p, s⟩)).elim
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inr ⟨r, q⟩)).elim
        · exact h₄ q s), by
          intro x hx
          by_cases hxe : x ∈ E
          · exact (h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ hxe⟩)).elim
              (fun q ↦ .inl (.inr q)) (fun s ↦ .inr (.inr s))
          · exact (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).elim
              (fun p ↦ .inl (.inl p)) (fun r ↦ .inr (.inl r))⟩
    (hu.mono (hup.trans subset_union_left)) (hv.mono (hvr.trans subset_union_left))

private def Covered (B W : Set X) (x : X) : Prop :=
  ∃ H K, Cut B H K ∧ x ∈ H ∧ W ⊆ K

private theorem finite_uncovered (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B O W : Set X} (hs : Stable B O W) (ha : Allows O W B)
    (ho : O.Nonempty) (hw : W.Nonempty) :
    {x ∈ B | ¬ Covered B W x}.Finite := by
  by_contra hi
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := splitInfinite (Set.not_finite.mp hi)
  have hEB : E ⊆ B := fun x hx ↦ (hE hx).1
  have hGB : G ⊆ B := fun x hx ↦ (hG hx).1
  obtain ⟨P, R, hpr, hop, hwr⟩ := h E hEB hei
  obtain ⟨Q, S, hqs, hoq, hws⟩ := h G hGB hgi
  have heq : Disjoint E Q := disjoint_left.mpr fun x hx hq ↦
    (hE hx).2 ⟨Q, S, { hqs with cover := (compl_subset_compl.mpr
      (union_subset hF hGB)).trans hqs.cover }, hq, hws⟩
  have hgp : Disjoint G P := disjoint_left.mpr fun x hx hp ↦
    (hG hx).2 ⟨P, R, { hpr with cover := (compl_subset_compl.mpr
      (union_subset hF hEB)).trans hpr.cover }, hp, hwr⟩
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  have h₆ := disjoint_left.mp heq
  have h₇ := disjoint_left.mp hgp
  exact noCut hf hfin (P := P ∩ Q) (R := R ∪ S)
    ⟨hpr.left.inter hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by grind), by
        intro x hx
        by_cases hr : x ∈ R
        · exact .inr (.inl hr)
        by_cases hs : x ∈ S
        · exact .inr (.inr hs)
        have hxe : x ∉ E := fun he ↦ h₆ he
          ((h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ he⟩)).resolve_right hs)
        have hp := (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).resolve_right hr
        have hxg : x ∉ G := fun hg ↦ h₇ hg hp
        exact .inl ⟨hp, (h₂ (show x ∈ (F ∪ G)ᶜ from
          not_or.mpr ⟨hx, hxg⟩)).resolve_right hs⟩⟩
    (ho.mono (subset_inter hop hoq)) (hw.mono (hwr.trans subset_union_left))

private theorem patch (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {B P R : Set X} (hb : B.Countable) (hc : Cut B P R) (hr : R.Nonempty)
    {W : ℕ → Set X} (hw : ∀ n, IsOpen (W n)) (hm : Monotone W)
    (hp : P ⊆ ⋃ n, W n) (ha : (P ∩ W 0).Nonempty)
    (hbad : ∀ n, {x ∈ B | ¬ Covered B (W n) x}.Finite) : False := by
  classical
  let F := {x ∈ B | ¬ Covered B (W 0) x}
  let D := B \ F
  have hd : D.Countable := hb.mono sdiff_subset
  let := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let k (d : D) := Nat.findGreatest (fun n ↦ Covered B (W n) d.val) (e d)
  have hcov (d : D) : Covered B (W (k d)) d.val :=
    Nat.findGreatest_spec (P := fun n ↦ Covered B (W n) d.val) (Nat.zero_le (e d)) (by
      by_contra hn
      exact d.property.2 ⟨d.property.1, hn⟩)
  have hfin (m : ℕ) : {d : D | k d < m}.Finite := by
    have h₁ := (Set.finite_Iio m).preimage he.injOn
    have h₂ := (hbad m).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D)).injOn
    apply (h₁.union h₂).subset
    intro d hlt
    rcases lt_or_ge (e d) m with h | h
    · exact Or.inl h
    · exact Or.inr ⟨d.property.1, fun hv ↦ not_lt.mpr (Nat.le_findGreatest h hv) hlt⟩
  unfold Covered at hcov
  choose H K c hH hK using hcov
  have hopen : IsOpen (P ∩ ⋂ d, K d) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx, hxK⟩
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hp hx)
    have hsmall : (⋂ d ∈ {d : D | k d < m}, K d) ∈ 𝓝 x :=
      (biInter_mem (hfin m)).mpr fun d _ ↦ (c d).right.mem_nhds (mem_iInter.mp hxK d)
    refine Filter.mem_of_superset
      (inter_mem (hc.left.mem_nhds hx) (inter_mem ((hw m).mem_nhds hxm) hsmall)) ?_
    rintro y ⟨hy, hym, hyk⟩
    refine ⟨hy, mem_iInter.mpr fun d ↦ ?_⟩
    rcases lt_or_ge (k d) m with h | h
    · exact mem_iInter₂.mp hyk d h
    · exact hK d (hm h hym)
  refine noCut hf (D := F) (P := P ∩ ⋂ d, K d) (R := R ∪ ⋃ d, H d) (hbad 0)
    ⟨hopen, hc.right.union (isOpen_iUnion fun d ↦ (c d).left), ?_, ?_⟩
    (ha.mono (inter_subset_inter_right _ (subset_iInter fun d ↦
      (hm (Nat.zero_le _)).trans (hK d)))) (hr.mono subset_union_left)
  · apply disjoint_left.mpr
    rintro x ⟨hx, h⟩ (r | u)
    · exact disjoint_left.mp hc.disj hx r
    obtain ⟨d, hd⟩ := mem_iUnion.mp u
    exact disjoint_left.mp (c d).disj hd (mem_iInter.mp h d)
  · intro x hx
    by_cases h : x ∈ ⋃ d, H d
    · exact Or.inr (Or.inr h)
    have hxb : x ∈ Bᶜ := fun h' ↦ h (mem_iUnion.mpr ⟨⟨x, h', hx⟩, hH _⟩)
    rcases hc.cover hxb with p | r
    · exact Or.inl ⟨p, mem_iInter.mpr fun d ↦
        ((c d).cover hxb).resolve_left (fun h' ↦ h (mem_iUnion.mpr ⟨d, h'⟩))⟩
    · exact Or.inr (Or.inl r)

private theorem finiteUnionBasis [SecondCountableTopology X] :
    ∃ b : Set (Set X), b.Countable ∧ b.Nonempty ∧
      (∀ U ∈ b, IsOpen U) ∧ (∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U := by
  classical
  obtain ⟨b, hbc, _, hb⟩ := exists_countable_basis X
  let := hbc.to_subtype
  let f (s : Finset b) := ⋃ i ∈ s, (i : Set X)
  refine ⟨range f, countable_range _, range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biUnion fun i _ ↦ hb.isOpen i.property
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    refine ⟨s ∪ t, ?_⟩
    ext x
    simp only [f, mem_iUnion, Finset.mem_union, mem_union]
    grind
  · intro U hu x hx
    obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨{⟨V, hv⟩}, by simp only [f, Finset.mem_singleton, iUnion_iUnion_eq_left]⟩, hxv, hvu⟩

private theorem exhaustion {b : Set (Set X)} (hbc : b.Countable)
    (hu : ∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b)
    (hb : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U)
    {P : Set X} (ho : IsOpen P) (hp : P.Nonempty) :
    ∃ U : ℕ → Set X, Monotone U ∧ P ⊆ ⋃ n, U n ∧
      ∀ n, U n ∈ b ∧ (U n).Nonempty ∧ U n ⊆ P := by
  let S := {V ∈ b | V.Nonempty ∧ V ⊆ P}
  have hs : S.Countable := hbc.mono fun _ h ↦ h.1
  obtain ⟨x, hx⟩ := hp
  obtain ⟨V, hv, hxv, hvp⟩ := hb P ho x hx
  obtain ⟨v, h⟩ := hs.exists_eq_range ⟨V, hv, ⟨x, hxv⟩, hvp⟩
  have hv' (n : ℕ) : v n ∈ S := h.symm ▸ mem_range_self n
  let U (n : ℕ) := ⋃ i ≤ n, v i
  refine ⟨U, fun i j hij ↦ iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨W, hw, hyw, hwp⟩ := hb P ho y hy
    obtain ⟨n, rfl⟩ := show W ∈ range v from h ▸ (show W ∈ S from ⟨hw, ⟨y, hyw⟩, hwp⟩)
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hyw⟩⟩
  · intro n
    refine ⟨?_, (hv' n).2.1.mono (subset_iUnion₂ (s := fun i (_ : i ≤ n) ↦ v i) n le_rfl),
      iUnion₂_subset fun i _ ↦ (hv' i).2.2⟩
    induction n with
    | zero => simpa [U] using (hv' 0).1
    | succ n ih =>
      rw [show U (n + 1) = U n ∪ v (n + 1) by
        ext y
        simp only [U, mem_iUnion, mem_union]
        grind]
      exact hu _ ih _ (hv' _).1

end InfiniteRemoval

open InfiniteRemoval

variable {X : Type*}

/-- In a second-countable completely normal space connected after every finite deletion,
every infinite set has a countably infinite subset with preconnected complement. -/
theorem exists_infinite_isPreconnected_compl [TopologicalSpace X]
    [SecondCountableTopology X] [CompletelyNormalSpace X]
    (hf : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ) {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ IsPreconnected Bᶜ := by
  obtain ⟨b, hbc, hbn, ho, hu, hb⟩ := finiteUnionBasis (X := X)
  let := hbc.to_subtype
  let := hbn.to_subtype
  obtain ⟨B, hBA, hB, hi, h⟩ := exists_infinite_stable_subset
    (fun i : b × b ↦ Allows i.1 i.2) (fun i ↦ allows_mono _ _) hA
  refine ⟨B, hBA, hB, hi, isPreconnected_of_forall_closedSeparator_inter_nonempty ?_⟩
  rintro S ⟨_, P, R, hp, hr, hd, hpn, hrn, he⟩
  by_contra hn
  have hc : Cut B P R := ⟨hp, hr, hd, by
    rw [he]
    exact fun x hx hxs ↦ hn ⟨x, hx, hxs⟩⟩
  obtain ⟨U, hm, hs, hU⟩ := exhaustion hbc hu hb hp hpn
  obtain ⟨x, hx⟩ := id hrn
  obtain ⟨V, hv, hxv, hvr⟩ := hb R hr x hx
  let W (n : ℕ) := U n ∪ V
  refine patch hf hB hc ⟨x, hx⟩ (W := W) (fun n ↦ (ho _ (hU n).1).union (ho _ hv))
    (fun i j hij ↦ union_subset_union (hm hij) Subset.rfl)
    (hs.trans (iUnion_mono fun _ ↦ subset_union_left))
    ((hU 0).2.1.mono (subset_inter (hU 0).2.2 subset_union_left)) ?_
  intro n
  obtain ⟨H, K, c, ⟨y, hy⟩, hk⟩ := discrepancy hf hi (U := U n) (V := V)
    (h (⟨_, (hU n).1⟩, ⟨V, hv⟩)) ⟨P, R, hc, (hU n).2.2, hvr⟩ (hU n).2.1 ⟨x, hxv⟩
  obtain ⟨O, ho', hyo, hoH⟩ := hb H c.left y hy
  exact finite_uncovered hf (O := O) (h (⟨O, ho'⟩, ⟨_, hu _ (hU n).1 _ hv⟩))
    ⟨H, K, c, hoH, hk⟩ ⟨y, hyo⟩ ((hU n).2.1.mono subset_union_left)

/-- Infinite removal in a Polish biconnected space without a dispersion point.
The surviving subspace retains all four hypotheses. -/
theorem exists_infinite_compl_polish_biconnected_not_dispersion [TopologicalSpace X]
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X)
    {A : Set X} (hA : A.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ B.Infinite ∧ Nontrivial (Bᶜ : Set X) ∧
      PolishSpace (Bᶜ : Set X) ∧ BiconnectedSpace (Bᶜ : Set X) ∧
      ¬HasDispersionPoint (Bᶜ : Set X) := by
  obtain ⟨L, hl, R, _, hli, hri, hd⟩ := splitInfinite hA
  obtain ⟨D, hdl, hdc, hdi, hconn⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd) hli
  have hi : Dᶜ.Infinite := hri.mono fun _ hr h ↦ disjoint_left.mp hd (hdl h) hr
  let := biconnectedSpace_of_isPreconnected hconn
  by_cases hdp : HasDispersionPoint (Dᶜ : Set X)
  case neg =>
    exact ⟨D, hdl.trans hl, hdc, hdi, nontrivial_coe_sort.mpr hi.nontrivial,
      hdc.isGδ_compl.polishSpace, inferInstance, hdp⟩
  obtain ⟨p, hp⟩ := hdp.exists_point
  let Y := ({p.val}ᶜ : Set X)
  let : Infinite X := infinite_univ_iff.mp (hA.mono (subset_univ _))
  let : Infinite Y := (finite_singleton p.val).infinite_compl.to_subtype
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected
    (isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p.val)
  have hy : ¬HasDispersionPoint Y :=
    not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hnd p.val
  have hdy : D ⊆ Y := fun x hx he ↦ p.property ((show x = p.val from he) ▸ hx)
  have hi' : (Subtype.val ⁻¹' D : Set Y).Infinite :=
    hdi.preimage (by rw [Subtype.range_val]; exact hdy)
  obtain ⟨E, he, hec, hei, hce⟩ := exists_infinite_isPreconnected_compl
    (fun _ ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hy) hi'
  let B := Subtype.val '' E
  have hbd : B ⊆ D := image_subset_iff.mpr he
  have hb : B.Countable := hec.image _
  have hsub := compl_subset_compl.mpr hbd
  have hlarge := hi.mono hsub
  have hpunct : IsPreconnected (Bᶜ \ {p.val}) := by
    have himg : Subtype.val '' Eᶜ = Bᶜ \ {p.val} := by
      ext x
      simp [B, Y]
      grind
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hce
  have hmany (z : X) : (Dᶜ \ {z}).Nontrivial :=
    (hi.sdiff (finite_singleton z)).nontrivial
  have hc : IsPreconnected Bᶜ := by
    obtain ⟨x, hx, _⟩ := hmany p.val
    rw [show Bᶜ = Dᶜ ∪ (Bᶜ \ {p.val}) from
      subset_antisymm (by have := p.property; grind) (union_subset hsub sdiff_subset)]
    exact hconn.union x hx.1 ⟨hsub hx.1, hx.2⟩ hpunct
  refine ⟨B, (hbd.trans hdl).trans hl, hb, hei.image Subtype.val_injective.injOn,
    nontrivial_coe_sort.mpr hlarge.nontrivial, hb.isGδ_compl.polishSpace,
    biconnectedSpace_of_isPreconnected hc, fun h ↦ ?_⟩
  obtain ⟨q, hq⟩ := h.exists_point
  have ht := IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hq
  have htd : IsTotallyDisconnected (Bᶜ \ {q.val}) := fun t hs ↦ ht t fun x hxt ↦
    let hx := hs hxt
    ⟨⟨x, hx.1⟩, fun heq ↦ hx.2 (congrArg Subtype.val heq), rfl⟩
  obtain ⟨x, hx, y, hy', hxy⟩ := hmany q.val
  by_cases heq : q.val = p.val
  · rw [← heq] at hpunct
    exact hxy (htd _ Subset.rfl hpunct ⟨hsub hx.1, hx.2⟩ ⟨hsub hy'.1, hy'.2⟩)
  have hsmall : IsPreconnected (Dᶜ \ {q.val}) := by
    by_cases hqD : q.val ∈ D
    · rw [show Dᶜ \ {q.val} = Dᶜ by grind]
      exact hconn
    let r : (Dᶜ : Set X) := ⟨q.val, hqD⟩
    have hr : r ∉ ({p} : Set (Dᶜ : Set X)) := fun e ↦ heq (congrArg Subtype.val e)
    have hcomp : connectedComponentIn {p}ᶜ r = {r} := by
      have hmem := mem_connectedComponentIn (show r ∈ ({p}ᶜ : Set (Dᶜ : Set X)) from hr)
      exact subset_antisymm (fun _ hz ↦
        hp _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn hz hmem)
        (singleton_subset_iff.mpr hmem)
    have hcr := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton hr
    rw [hcomp] at hcr
    have himg : Subtype.val '' ({r}ᶜ : Set (Dᶜ : Set X)) = Dᶜ \ {q.val} := by
      ext z
      simp [r]
    rw [← himg]
    exact IsInducing.subtypeVal.isPreconnected_image.mpr hcr
  exact hxy (htd _ (sdiff_subset_sdiff hsub Subset.rfl) hsmall hx hy')

end TopologyByExample
