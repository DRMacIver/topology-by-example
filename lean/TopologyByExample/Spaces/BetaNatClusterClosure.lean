/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# An anticompact countably compact space of cardinality `𝔠`

The witness is a subspace of `βℕ`. Choose a cluster point `clu s` of every sequence `s` in
`βℕ`. Starting from the `𝔠` branch ultrafilters, close under `clu`: the points of the witness are
the values of the well-founded terms built from branch ultrafilters by the operation `clu`.
Every sequence in the witness has a cluster point in it, so it is countably compact. A term is
determined by its labelled tree, a function from finite sequences of natural numbers to a set of
cardinality `𝔠`, so there are at most `𝔠 ^ ℵ₀ = 𝔠` terms and the witness has cardinality `𝔠`.

Every infinite compact subset `K` of `βℕ` has cardinality at least `2 ^ 𝔠`. Inside `K` there is a
sequence of points `x n` with pairwise disjoint relatively open neighbourhoods, and shrinking basic
clopen sets of `βℕ` gives pairwise disjoint subsets `t n` of `ℕ` with `t n ∈ x n`. For an
ultrafilter `v` on `ℕ`, a limit of `x` along `v` lies in `K`; two different ultrafilters `v`, `w`
are separated by some `S ∈ v` with `Sᶜ ∈ w`, and the clopen set of ultrafilters containing
`⋃ n ∈ S, t n` separates their limits. Hence every compact subset of the witness is finite.

The declarations are in the namespace `TopologyByExample.BetaNatClusterClosure`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.BetaNatClusterClosure

/-- An infinite compact subset of `βℕ` has at least as many points as `βℕ`. -/
theorem mk_ultrafilter_le_of_isCompact {K : Set (Ultrafilter ℕ)} (hK : IsCompact K)
    (hinf : K.Infinite) : #(Ultrafilter ℕ) ≤ #K := by
  classical
  have : Infinite K := hinf.to_subtype
  obtain ⟨U, hUinf, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.1 (hUo n)
  choose x hx using fun n ↦ (hUinf n).nonempty
  -- the point `x n` lies in no `W m` with `m ≠ n`
  have hxW : ∀ m n, m ≠ n → (x n : Ultrafilter ℕ) ∉ W m := by
    intro m n hmn hm
    have h1 : x n ∈ U m := by rw [← hWU m]; exact hm
    exact (hUd hmn).ne_of_mem h1 (hx n) rfl
  choose s hs hsW using fun n ↦ ultrafilterBasis_is_basis.exists_subset_of_mem_open
    (show (x n : Ultrafilter ℕ) ∈ W n by
      have := hx n; rw [← hWU n] at this; exact this) (hWo n)
  -- `s n` gives a basic open set
  have hsn : ∀ n, ∃ a : Set ℕ, s n = {u | a ∈ u} := fun n ↦ by
    obtain ⟨a, ha⟩ := hs n; exact ⟨a, ha.symm⟩
  choose a ha using hsn
  have hax : ∀ n, a n ∈ (x n : Ultrafilter ℕ) := fun n ↦ by
    have := (hsW n).1; rw [ha n] at this; exact this
  have hnax : ∀ m n, m ≠ n → a m ∉ (x n : Ultrafilter ℕ) := fun m n hmn h ↦
    hxW m n hmn ((hsW m).2 (by rw [ha m]; exact h))
  let t : ℕ → Set ℕ := fun n ↦ a n \ ⋃ m ∈ Iio n, a m
  have htx : ∀ n, t n ∈ (x n : Ultrafilter ℕ) := by
    intro n
    refine inter_mem (hax n) (Ultrafilter.compl_mem_iff_notMem.2 ?_)
    rw [Ultrafilter.finite_biUnion_mem_iff (finite_Iio n)]
    rintro ⟨m, hm, hmx⟩
    exact hnax m n (ne_of_lt hm) hmx
  have htd : ∀ m n, m ≠ n → Disjoint (t m) (t n) := by
    intro m n hmn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact disjoint_left.2 fun k hkm hkn ↦ hkn.2 (mem_biUnion h hkm.1)
    · exact disjoint_left.2 fun k hkm hkn ↦ hkm.2 (mem_biUnion h hkn.1)
  -- the set of ultrafilters containing `⋃ n ∈ S, t n` separates `x n` for `n ∈ S` from the rest
  let T : Set ℕ → Set ℕ := fun S ↦ ⋃ n ∈ S, t n
  have hT : ∀ S n, T S ∈ (x n : Ultrafilter ℕ) ↔ n ∈ S := by
    intro S n
    refine ⟨fun h ↦ ?_, fun h ↦ mem_of_superset (htx n) (subset_biUnion_of_mem h)⟩
    by_contra hn
    have hdisj : Disjoint (T S) (t n) := by
      refine disjoint_iUnion₂_left.2 fun m hm ↦ htd m n ?_
      rintro rfl; exact hn hm
    exact (x n : Ultrafilter ℕ).neBot.ne (empty_mem_iff_bot.1 (by
      simpa [hdisj.inter_eq] using inter_mem h (htx n)))
  -- limits along ultrafilters
  have hlim : ∀ v : Ultrafilter ℕ, ∃ y ∈ K,
      ((v.map fun n ↦ (x n : Ultrafilter ℕ) : Ultrafilter (Ultrafilter ℕ)) :
        Filter (Ultrafilter ℕ)) ≤ 𝓝 y := fun v ↦
    hK.ultrafilter_le_nhds _ (by
      rw [Ultrafilter.coe_map, le_principal_iff]
      exact mem_map.2 (univ_mem' fun n ↦ (x n).property))
  choose L hLK hL using hlim
  have hLmem : ∀ v S, S ∈ v → T S ∈ L v := by
    intro v S hS
    have := (ultrafilter_isClosed_basic (T S)).mem_of_tendsto (hL v)
      (mem_of_superset hS fun n hn ↦ (hT S n).2 hn)
    exact this
  refine mk_le_of_injective (f := fun v ↦ (⟨L v, hLK v⟩ : K)) fun v w hvw ↦ ?_
  have hvw' : L v = L w := congrArg Subtype.val hvw
  by_contra hne
  obtain ⟨S, hSv, hSw⟩ : ∃ S, S ∈ v ∧ Sᶜ ∈ w := by
    by_contra hcon
    push Not at hcon
    exact hne (Ultrafilter.ext fun S ↦ ⟨fun h ↦ by
      by_contra h'; exact hcon S h (Ultrafilter.compl_mem_iff_notMem.2 h'), fun h ↦ by
      by_contra h'
      exact hcon Sᶜ (Ultrafilter.compl_mem_iff_notMem.2 h') (by simpa using h)⟩)
  have h1 := hLmem v S hSv
  have h2 := hLmem w Sᶜ hSw
  rw [hvw'] at h1
  have hdisj : Disjoint (T S) (T Sᶜ) := by
    refine disjoint_iUnion₂_left.2 fun m hm ↦ disjoint_iUnion₂_right.2 fun n hn ↦ htd m n ?_
    rintro rfl; exact hn hm
  exact (L w).neBot.ne (empty_mem_iff_bot.1 (by simpa [hdisj.inter_eq] using inter_mem h1 h2))

/-- A chosen cluster point of every sequence in `βℕ`. -/
noncomputable def clu (s : ℕ → Ultrafilter ℕ) : Ultrafilter ℕ :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose

/-- The chosen point is a cluster point of the sequence. -/
theorem mapClusterPt_clu (s : ℕ → Ultrafilter ℕ) : MapClusterPt (clu s) atTop s :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose_spec.2

/-- Well-founded terms built from branches by the countable operation `clu`. -/
inductive Term : Type
  /-- A branch of the binary tree. -/
  | base (b : ℕ → Bool) : Term
  /-- The chosen cluster point of a sequence of terms. -/
  | lim (s : ℕ → Term) : Term

/-- The value of a term in `βℕ`. -/
noncomputable def eval : Term → Ultrafilter ℕ
  | .base b => StoneCechNaturals.branchUltrafilter b
  | .lim s => clu fun n ↦ eval (s n)

/-- The labelled tree of a term. -/
def code : Term → List ℕ → Option (Option (ℕ → Bool))
  | .base b, [] => some (some b)
  | .base _, _ :: _ => none
  | .lim _, [] => some none
  | .lim s, n :: l => code (s n) l

/-- A term is determined by its labelled tree. -/
theorem code_injective : Injective code := by
  intro t
  induction t with
  | base b =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp_all [code]
    | lim s' => have := congrFun h []; simp [code] at this
  | lim s ih =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp [code] at this
    | lim s' =>
      congr 1
      funext n
      exact ih n (funext fun l ↦ congrFun h (n :: l))

/-- There are at most `𝔠` terms. -/
theorem mk_term_le : #Term ≤ 𝔠 := by
  refine (mk_le_of_injective code_injective).trans_eq ?_
  rw [← power_def, mk_list_eq_aleph0, mk_option, mk_option]
  have h2 : #(ℕ → Bool) = 𝔠 := by simp
  rw [h2, add_one_of_aleph0_le aleph0_le_continuum, add_one_of_aleph0_le aleph0_le_continuum,
    continuum_power_aleph0]

/-- The witness: the values of all terms. -/
abbrev Space : Type := range eval

/-- The witness is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_)
  choose τ hτ using fun n ↦ (x n).property
  refine ⟨⟨eval (.lim τ), mem_range_self _⟩, mem_univ _, ?_⟩
  refine Topology.IsInducing.subtypeVal.mapClusterPt_iff.1 ?_
  have : (Subtype.val ∘ x) = fun n ↦ eval (τ n) := funext fun n ↦ (hτ n).symm
  change MapClusterPt (clu fun n ↦ eval (τ n)) atTop (Subtype.val ∘ x)
  rw [this]
  exact mapClusterPt_clu _

/-- The witness has cardinality `𝔠`. -/
theorem mk_space : #Space = 𝔠 := by
  refine le_antisymm ((mk_range_le).trans mk_term_le) ?_
  have h2 : #(ℕ → Bool) = 𝔠 := by simp
  rw [← h2]
  refine mk_le_of_injective (f := fun b ↦ (⟨eval (.base b), mem_range_self _⟩ : Space))
    fun b b' h ↦ StoneCechNaturals.branchUltrafilter_injective (congrArg Subtype.val h)

/-- Every compact subset of the witness is finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hinf
  have hK : IsCompact (Subtype.val '' s : Set (Ultrafilter ℕ)) := hs.image continuous_subtypeVal
  have hKinf : (Subtype.val '' s : Set (Ultrafilter ℕ)).Infinite :=
    Set.Infinite.image Subtype.val_injective.injOn hinf
  have h1 := mk_ultrafilter_le_of_isCompact hK hKinf
  have h2 : #(Subtype.val '' s : Set (Ultrafilter ℕ)) ≤ 𝔠 :=
    (mk_image_le.trans (mk_set_le s)).trans mk_space.le
  have h3 := h1.trans h2
  rw [UltrafilterCardinalities.stoneCech] at h3
  exact (cantor 𝔠).not_ge h3

end TopologyByExample.BetaNatClusterClosure
