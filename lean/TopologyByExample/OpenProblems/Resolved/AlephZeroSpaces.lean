/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.Resolved.BlockFilters
public import TopologyByExample.OpenProblems.Resolved.PointFilterSpace
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.PiNat

/-!
# `ℵ₀`-spaces are not preserved by `u`-equivalence

Let `T` be the tree of finite sequences of zeros and ones, and call a set of nodes thin if its
chains have a bounded number of elements. We consider the complements of thin sets as a filter on
`T`, and the two filters on pairs of a node and a number from
`BlockFilters`. They give two countable spaces with one nonisolated
point, and a uniform homeomorphism of the powers of the line over these spaces which respects
continuity. In one of the spaces every compact set is finite, so it is an `ℵ₀`-space. In the other
one each branch of the tree gives a sequence converging to the point at infinity, while antichains
give closed sets, and there is no countable `k`-network.

This answers two questions of Arhangel'skii from Tkachuk's problem book in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.AlephZeroSpaces

open PointFilterSpace BlockFilters

/-! ### The filter on the tree -/

/-- Finite sequences of zeros and ones, the last element first. -/
private abbrev Node : Type := List Bool

/-- The nodes `s` and `t` are comparable. -/
private def Comp (s t : Node) : Prop := s <:+ t ∨ t <:+ s

/-- The complements of the thin sets of nodes. -/
private def tree : Filter Node where
  sets := {G | ∃ n : ℕ, ∀ C : Set Node, C ⊆ Gᶜ → (∀ s ∈ C, ∀ t ∈ C, Comp s t) → C.encard ≤ n}
  univ_sets := ⟨0, fun C hC _ ↦ by
    rw [compl_univ, subset_empty_iff] at hC
    rw [hC, encard_empty]
    exact zero_le⟩
  sets_of_superset := fun ⟨n, hn⟩ hGG' ↦
    ⟨n, fun C hC ↦ hn C (hC.trans (compl_subset_compl.2 hGG'))⟩
  inter_sets := fun {G G'} ⟨n, hn⟩ ⟨n', hn'⟩ ↦ ⟨n + n', fun C hC h ↦ by
    have h1 := hn (C ∩ Gᶜ) inter_subset_right fun s hs t ht ↦ h s hs.1 t ht.1
    have h2 := hn' (C ∩ G'ᶜ) inter_subset_right fun s hs t ht ↦ h s hs.1 t ht.1
    have h3 : C ⊆ C ∩ Gᶜ ∪ C ∩ G'ᶜ := fun s hs ↦ by
      by_cases hG : s ∈ G
      · exact .inr ⟨hs, fun hG' ↦ hC hs ⟨hG, hG'⟩⟩
      · exact .inl ⟨hs, hG⟩
    refine (encard_le_encard h3).trans ((encard_union_le _ _).trans ?_)
    exact_mod_cast add_le_add h1 h2⟩

private theorem tree_le_cofinite : tree ≤ cofinite := fun G hG ↦ by
  have hG : Gᶜ.Finite := hG
  refine ⟨Gᶜ.ncard, fun C hC _ ↦ (encard_le_encard hC).trans_eq ?_⟩
  exact hG.cast_ncard_eq.symm

/-- The numbers of the nodes. -/
private def num (t : Node) : ℕ := Encodable.encode t

private theorem num_injective : Function.Injective num := Encodable.encode_injective

private theorem tendsto_num : Tendsto num tree atTop :=
  (Nat.cofinite_eq_atTop ▸ num_injective.tendsto_cofinite).mono_left tree_le_cofinite

/-- The filter on the index set for the first space. -/
private abbrev lX : Filter (Idx num) := heads tree num

/-- The filter on the index set for the second space. -/
private abbrev lY : Filter (Idx num) := sparse tendsto_num

private theorem eventually_block {S : Set (Idx num)} (hS : S ∈ cofinite) :
    ∀ᶠ t in tree, ∀ i, (⟨t, i⟩ : Idx num) ∈ S := by
  have h : (Sigma.fst '' Sᶜ).Finite := (mem_cofinite.1 hS).image _
  filter_upwards [tree_le_cofinite h.compl_mem_cofinite] with t ht i
  by_contra h'
  exact ht ⟨_, h', rfl⟩

private theorem lX_le_cofinite : lX ≤ cofinite := fun _ hS ↦ mem_heads.2 fun _ ↦
  (eventually_block hS).mono fun _ ht i _ ↦ ht i

private theorem lY_le_cofinite : lY ≤ cofinite := fun S hS ↦ (mem_sparse _).2 fun m ↦
  (eventually_block hS).mono fun t ht ↦ by
    have : {i | (⟨t, i⟩ : Idx num) ∉ S} = ∅ := eq_empty_of_forall_notMem fun i hi ↦ hi (ht i)
    rw [this, encard_empty]
    exact zero_le

/-! ### The space with finite compact sets -/

/-- A set of isolated points in a compact set is finite if it is closed. -/
private theorem finite_of_compl_mem {A : Type} {l : Filter A} {K : Set (Pt l)} (hK : IsCompact K)
    {S : Set A} (hS : Sᶜ ∈ l) (hSK : pt '' S ⊆ K) : S.Finite := by
  have h0 : (infty : Pt l) ∉ pt '' S := fun ⟨a, _, ha⟩ ↦ pt_ne_infty a ha
  have h1 : IsCompact (pt '' S : Set (Pt l)) := by
    refine hK.of_isClosed_subset ((isClosed_iff_of_notMem h0).2 ?_) hSK
    rw [preimage_image_eq _ pt_injective]
    exact hS
  obtain ⟨t, -, ht⟩ := h1.elim_nhds_subcover (fun x ↦ {x}) fun x hx ↦
    (isOpen_of_notMem fun h ↦ h0 (mem_singleton_iff.1 h ▸ hx)).mem_nhds rfl
  refine Finite.of_finite_image (t.finite_toSet.subset fun x hx ↦ ?_) pt_injective.injOn
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht hx)
  exact mem_singleton_iff.1 hxy ▸ hy

private theorem finite_of_isCompact {K : Set (Pt lY)} (hK : IsCompact K) : K.Finite := by
  let S : Set (Idx num) := pt ⁻¹' K
  have hb : (Sigma.fst '' S).Finite := by
    choose! p hp using fun t (ht : t ∈ Sigma.fst '' S) ↦ ht
    have h2 : (p '' (Sigma.fst '' S))ᶜ ∈ lY := (mem_sparse _).2 fun m ↦ .of_forall fun t ↦ by
      refine (encard_le_one_iff.2 fun i j hi hj ↦ ?_).trans
        (by exact_mod_cast Nat.one_le_pow _ _ (by norm_num))
      obtain ⟨s, hs, hsi⟩ := not_not.1 hi
      obtain ⟨s', hs', hsj⟩ := not_not.1 hj
      have h3 : s = t := (hp s hs).2.symm.trans (congrArg Sigma.fst hsi)
      have h4 : s' = t := (hp s' hs').2.symm.trans (congrArg Sigma.fst hsj)
      subst h3 h4
      simpa using hsi.symm.trans hsj
    have h3 := finite_of_compl_mem hK h2 (by
      rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
      exact (hp s hs).1)
    exact Finite.of_finite_image h3 fun s hs s' hs' hss ↦
      (hp s hs).2.symm.trans ((congrArg Sigma.fst hss).trans (hp s' hs').2)
  have hS : S.Finite := by
    refine (hb.biUnion fun t _ ↦ finite_range fun i ↦ (⟨t, i⟩ : Idx num)).subset fun p hp ↦ ?_
    exact mem_biUnion (mem_image_of_mem _ hp) ⟨p.2, rfl⟩
  refine ((hS.image pt).insert infty).subset fun x hx ↦ ?_
  rcases cases x with rfl | ⟨a, rfl⟩
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨a, hx, rfl⟩

private theorem isAlephZeroSpace_Y : IsAlephZeroSpace (Pt lY) := by
  have := t35Space lY_le_cofinite
  have : Countable (Pt lY) := inferInstanceAs (Countable (Option (Idx num)))
  refine ⟨inferInstance, inferInstance, {F | F.Finite}, ?_, fun K U hK _ h ↦ ?_⟩
  · have h := countable_ofPred_finite_subset (countable_univ (α := Pt lY))
    simpa only [subset_univ, and_true] using h
  refine ⟨{K}, fun A hA ↦ ?_, ?_, ?_⟩
  · rw [Finset.mem_singleton.1 hA]
    exact finite_of_isCompact hK
  · simp
  · simpa using h

/-! ### The other space -/

/-- The last point of each block. -/
private def last (t : Node) : Idx num := ⟨t, Fin.last _⟩

private theorem last_injective : Function.Injective last := fun _ _ h ↦ congrArg Sigma.fst h

private theorem isOpen_compl_image {S : Set Node} (hS : Sᶜ ∈ tree) :
    IsOpen (pt '' (last '' S) : Set (Pt lX))ᶜ := by
  refine isOpen_iff.2 fun _ ↦ mem_heads.2 fun m ↦
    (show ∀ᶠ t in tree, t ∈ Sᶜ from hS).mono fun t ht i _ ↦ ?_
  rintro ⟨_, ⟨s, hs, rfl⟩, h⟩
  have h' : s = t := congrArg Sigma.fst (pt_injective h)
  exact ht (h' ▸ hs)

private theorem eventually_last {S : Set (Idx num)} (hS : S ∈ lX) : ∀ᶠ t in tree, last t ∈ S := by
  filter_upwards [mem_heads.1 hS 1, tendsto_num.eventually_ge_atTop 1] with t ht h1
  refine ht _ ?_
  have h2 : 3 ^ num t = 3 ^ (num t - 1) * 3 := by rw [← pow_succ, Nat.sub_add_cancel h1]
  change 2 * 3 ^ (num t - 1) ≤ 3 ^ num t
  omega

private theorem res_suffix (b : ℕ → Bool) {i k : ℕ} (h : i ≤ k) :
    PiNat.res b i <:+ PiNat.res b k := by
  induction k, h using Nat.le_induction with
  | base => exact List.suffix_rfl
  | succ k _ ih => rw [PiNat.res_succ]; exact ih.trans (List.suffix_cons _ _)

private theorem eq_res_of_suffix {b : ℕ → Bool} {k : ℕ} {s : Node} (h : s <:+ PiNat.res b k) :
    s = PiNat.res b s.length := by
  have h1 : s.length ≤ k := by simpa using h.length_le
  exact (List.suffix_of_suffix_length_le h (res_suffix b h1) (by simp)).eq_of_length (by simp)

/-- The compact set given by a branch. -/
private def branch (b : ℕ → Bool) : Set (Pt lX) :=
  insert infty (range fun n ↦ pt (last (PiNat.res b n)))

private theorem isCompact_branch (b : ℕ → Bool) : IsCompact (branch b) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hKU (mem_insert _ _))
  obtain ⟨n, hn⟩ := eventually_last (hU i hi)
  have h1 : (branch b \ U i).Finite := by
    let C : Set Node := {t | last t ∈ (pt ⁻¹' U i : Set (Idx num))}ᶜ ∩ range (PiNat.res b)
    have hC : C.Finite := by
      refine finite_of_encard_le_coe (hn C inter_subset_left ?_)
      rintro _ ⟨-, k, rfl⟩ _ ⟨-, j, rfl⟩
      exact (le_total k j).imp (res_suffix b) (res_suffix b)
    refine (hC.image fun t ↦ (pt (last t) : Pt lX)).subset ?_
    rintro x ⟨rfl | ⟨k, rfl⟩, hx⟩
    · exact (hx hi).elim
    · exact ⟨_, ⟨hx, k, rfl⟩, rfl⟩
  obtain ⟨t, ht⟩ := h1.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hKU)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hxi
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨hx, hxi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

/-- For countably many sets there is a branch such that each of the sets which contains almost all
of the branch also contains almost all of other branches which agree with it for a long time. -/
private theorem exists_branch {P : Set (Set (Pt lX))} (hP : P.Countable) :
    ∃ b : ℕ → Bool, ∀ Q ∈ P, branch b ⊆ Q → ∀ k, ∃ t : Node, pt (last t) ∈ Q ∧
      PiNat.res b k <:+ t ∧ ∀ n, PiNat.res b n ≠ t := by
  let H : Set (Pt lX) → Set (ℕ → Bool) := fun Q ↦
    {b | ∃ n, ∀ j, n ≤ j → pt (last (PiNat.res b j)) ∈ Q}
  let I : Set (Pt lX) → ℕ → Set (ℕ → Bool) := fun Q k ↦
    {b | b ∈ H Q ∧ ∀ b' ∈ H Q, PiNat.res b' k = PiNat.res b k → b' = b}
  have h1 : ∀ Q k, (I Q k).Countable := fun Q k ↦ by
    refine countable_of_injective_of_countable_image (f := fun b ↦ PiNat.res b k)
      (fun b hb b' hb' h ↦ hb'.2 b hb.1 h) (to_countable _)
  have h2 : (⋃ Q ∈ P, ⋃ k, I Q k).Countable := hP.biUnion fun Q _ ↦ countable_iUnion (h1 Q)
  have h3 : ¬ (Set.univ : Set (ℕ → Bool)).Countable := fun h ↦ by
    have h' := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 h)
    rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat] at h'
    exact (Cardinal.cantor _).not_ge h'
  obtain ⟨b, -, hb⟩ := not_subset.1 fun h ↦ h3 (h2.mono h)
  refine ⟨b, fun Q hQ hbQ k ↦ ?_⟩
  have hbH : b ∈ H Q := ⟨0, fun j _ ↦ hbQ (mem_insert_of_mem _ ⟨j, rfl⟩)⟩
  have h4 : b ∉ I Q k := fun h ↦ hb (mem_biUnion hQ (mem_iUnion.2 ⟨k, h⟩))
  obtain ⟨b', ⟨n, hn⟩, hk, hne⟩ : ∃ b' ∈ H Q, PiNat.res b' k = PiNat.res b k ∧ b' ≠ b := by
    by_contra! h
    exact h4 ⟨hbH, h⟩
  obtain ⟨j, hj⟩ := Function.ne_iff.1 hne
  let r := max k (max n (j + 1))
  refine ⟨PiNat.res b' r, hn r ((le_max_left _ _).trans (le_max_right _ _)),
    hk ▸ res_suffix b' (le_max_left _ _), fun m hm ↦ hj ?_⟩
  obtain rfl : m = r := by simpa using congrArg List.length hm
  exact PiNat.res_eq_res.1 hm.symm
    ((Nat.lt_succ_self j).trans_le ((le_max_right n _).trans (le_max_right k _)))

private theorem not_isAlephZeroSpace_X : ¬ IsAlephZeroSpace (Pt lX) := by
  classical
  rintro ⟨-, -, P, hP, hnet⟩
  -- finite unions
  let P' : Set (Set (Pt lX)) := (fun F : Finset (Set (Pt lX)) ↦ ⋃ A ∈ F, A) '' {F | ↑F ⊆ P}
  have hP' : P'.Countable := Countable.image (countable_of_injective_of_countable_image
    (f := fun F : Finset (Set (Pt lX)) ↦ (F : Set (Set (Pt lX)))) Finset.coe_injective.injOn
    ((countable_ofPred_finite_subset hP).mono (by
      rintro _ ⟨F, hF, rfl⟩
      exact ⟨F.finite_toSet, hF⟩))) _
  obtain ⟨b, hb⟩ := exists_branch hP'
  let R : Set (Set (Pt lX)) := {Q ∈ P' | branch b ⊆ Q}
  have hnet' : ∀ U, IsOpen U → branch b ⊆ U → ∃ Q ∈ R, Q ⊆ U := fun U hU hbU ↦ by
    obtain ⟨F, hF, h1, h2⟩ := hnet _ U (isCompact_branch b) hU hbU
    exact ⟨_, ⟨⟨F, hF, rfl⟩, h1⟩, h2⟩
  obtain ⟨Q₀, hQ₀, -⟩ := hnet' _ isOpen_univ (subset_univ _)
  obtain ⟨Q, hQ⟩ := (hP'.mono (sep_subset _ _)).exists_eq_range ⟨Q₀, hQ₀⟩
  have hQR : ∀ n, Q n ∈ P' ∧ branch b ⊆ Q n := fun n ↦ hQ.symm.subset (mem_range_self n)
  choose t htQ htb htn using fun n ↦ hb (Q n) (hQR n).1 (hQR n).2
  let k : ℕ → ℕ := fun n ↦ Nat.rec 0 (fun n k ↦ max k (t n k).length) n
  have hk : ∀ n, k (n + 1) = max (k n) (t n (k n)).length := fun n ↦ rfl
  have hkm : Monotone k := monotone_nat_of_le_succ fun n ↦ hk n ▸ le_max_left _ _
  let s : ℕ → Node := fun n ↦ t n (k n)
  have hs : ∀ n n', n < n' → ¬ Comp (s n) (s n') := fun n n' h hc ↦ by
    have h1 : (s n).length ≤ k n' := (hk n ▸ le_max_right _ _ : _ ≤ k (n + 1)).trans (hkm h)
    have h2 : PiNat.res b (k n') <:+ s n' := htb n' (k n')
    have h3 : s n <:+ PiNat.res b (k n') := by
      rcases hc with hc | hc
      · exact List.suffix_of_suffix_length_le hc h2 (by simpa using h1)
      · have h4 := h2.trans hc
        have h5 : PiNat.res b (k n') = s n := h4.eq_of_length_le (by simpa using h1)
        exact h5 ▸ List.suffix_rfl
    exact htn n (k n) _ (eq_res_of_suffix h3).symm
  have hanti : (range s)ᶜ ∈ tree := by
    refine ⟨1, fun C hC h ↦ ?_⟩
    rw [compl_compl] at hC
    refine encard_le_one_iff.2 fun x y hx hy ↦ ?_
    obtain ⟨n, rfl⟩ := hC hx
    obtain ⟨n', rfl⟩ := hC hy
    rcases lt_trichotomy n n' with h' | rfl | h'
    · exact (hs n n' h' (h _ hx _ hy)).elim
    · rfl
    · exact (hs n' n h' (h _ hy _ hx)).elim
  obtain ⟨Q', hQ', hU⟩ := hnet' _ (isOpen_compl_image hanti) fun x hx ↦ by
    rintro ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, rfl⟩
    rcases hx with hx | ⟨j, hx⟩
    · exact pt_ne_infty _ hx
    · exact htn n (k n) j (last_injective (pt_injective hx))
  obtain ⟨n, rfl⟩ := hQ.subset hQ'
  exact hU (htQ n (k n)) ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, rfl⟩

private theorem exists_equivalence : ∃ Θ : (Pt lY → ℝ) ≃ (Pt lX → ℝ), UniformContinuous Θ ∧
    UniformContinuous Θ.symm ∧ ∀ f, Continuous (Θ f) ↔ Continuous f := by
  obtain ⟨Θ, h1, h2, h3⟩ := exists_automorphism tendsto_num
  exact exists_equiv Θ h1 h2 h3

/-- **TBE-OP-2773**, negative answer. -/
theorem op2773 : ¬ TkachukCpVol4.UEquivPreservesAlephZeroSpace := fun h ↦ by
  obtain ⟨Θ, h1, h2, h3⟩ := exists_equivalence
  exact not_isAlephZeroSpace_X (h _ _ (t35Space lY_le_cofinite) (t35Space lX_le_cofinite)
    (uEquivalent Θ h1 h2 h3) isAlephZeroSpace_Y)

/-- **TBE-OP-3914**, negative answer. -/
theorem op3914 : ¬ TkachukCpVol4.ATEquivPreservesAlephZeroSpace := fun h ↦ by
  obtain ⟨Θ, h1, h2, h3⟩ := exists_equivalence
  refine not_isAlephZeroSpace_X (h _ _ (t35Space lY_le_cofinite) (t35Space lX_le_cofinite)
    ⟨⟨Θ, h1.continuous, h2.continuous⟩, ?_⟩ isAlephZeroSpace_Y)
  ext g
  refine ⟨?_, fun hg ↦ ⟨Θ.symm g, (h3 _).1 ?_, Θ.apply_symm_apply g⟩⟩
  · rintro ⟨f, hf, rfl⟩
    exact (h3 f).2 hf
  · rwa [Θ.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.AlephZeroSpaces

end
