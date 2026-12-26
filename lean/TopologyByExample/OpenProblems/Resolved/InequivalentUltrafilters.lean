/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.LeafBundle001
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Pairwise inequivalent uniform ultrafilters

Two ultrafilters on an infinite set `M` are equivalent if one is the image of the other under a map
which is injective on a member. There are sequences of pairwise inequivalent uniform ultrafilters on
`M`, because `M` has `2 ^ 2 ^ #M` uniform ultrafilters (B. Pospíšil, 1937) and an equivalence class
has at most `2 ^ #M` elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

variable {M : Type}

/-- An ultrafilter is uniform if all its members have full cardinality. -/
def Uniform (q : Ultrafilter M) : Prop := ∀ Q ∈ q, #Q = #M

/-- The ultrafilter `q'` is the image of `q` under a map which is injective on a member of `q`. -/
def Equivalent (q q' : Ultrafilter M) : Prop :=
  ∃ (e : M → M) (Q : Set M), Q ∈ q ∧ InjOn e Q ∧ q' = q.map e

/-- If two ultrafilters have a common image, the second under a map which is injective on a
member, then the second is an image of the first. -/
theorem exists_map_of_map_eq {A A' Z : Type} {q : Ultrafilter A} {q' : Ultrafilter A'}
    {g : A → Z} {g' : A' → Z} {Q' : Set A'} (hQ' : Q' ∈ q') (hg' : InjOn g' Q')
    (h : q.map g = q'.map g') :
    ∃ e : A → A', q' = q.map e ∧ ∃ R ∈ q, ∀ x ∈ R, g' (e x) = g x := by
  classical
  have hR : g ⁻¹' (g' '' Q') ∈ q := by
    have h1 : g' '' Q' ∈ q'.map g' :=
      Ultrafilter.mem_map.2 (mem_of_superset hQ' (subset_preimage_image g' Q'))
    rwa [← h] at h1
  obtain ⟨a₀, -⟩ := q'.nonempty_of_mem hQ'
  have hex (x : A) : ∃ y : A', x ∈ g ⁻¹' (g' '' Q') → y ∈ Q' ∧ g' y = g x := by
    by_cases hx : x ∈ g ⁻¹' (g' '' Q')
    · obtain ⟨y, hy, hyx⟩ := hx
      exact ⟨y, fun _ ↦ ⟨hy, hyx⟩⟩
    · exact ⟨a₀, fun h' ↦ absurd h' hx⟩
  choose e he using hex
  refine ⟨e, ?_, _, hR, fun x hx ↦ (he x hx).2⟩
  refine (Ultrafilter.coe_le_coe.1 fun S hS ↦ ?_).symm
  have h1 : g' '' (S ∩ Q') ∈ q'.map g' :=
    Ultrafilter.mem_map.2 (mem_of_superset (inter_mem hS hQ') (subset_preimage_image g' _))
  rw [← h] at h1
  refine Ultrafilter.mem_map.2 (mem_of_superset (inter_mem hR h1) fun x hx ↦ ?_)
  obtain ⟨y, ⟨hyS, hyQ⟩, hyx⟩ := hx.2
  have h2 : e x = y := hg' (he x hx.1).1 hyQ ((he x hx.1).2.trans hyx.symm)
  rw [mem_preimage, h2]
  exact hyS

/-- The same with both maps injective on members: then the connecting map is injective too. -/
theorem exists_injOn_map_of_map_eq {A A' Z : Type} {q : Ultrafilter A} {q' : Ultrafilter A'}
    {g : A → Z} {g' : A' → Z} {Q : Set A} {Q' : Set A'} (hQ : Q ∈ q) (hQ' : Q' ∈ q')
    (hg : InjOn g Q) (hg' : InjOn g' Q') (h : q.map g = q'.map g') :
    ∃ (e : A → A') (R : Set A), R ∈ q ∧ InjOn e R ∧ q' = q.map e := by
  obtain ⟨e, he, R, hR, heR⟩ := exists_map_of_map_eq hQ' hg' h
  refine ⟨e, Q ∩ R, inter_mem hQ hR, fun x hx y hy hxy ↦ hg hx.1 hy.1 ?_, he⟩
  rw [← heR x hx.2, ← heR y hy.2, hxy]

theorem Equivalent.symm {q q' : Ultrafilter M} (h : Equivalent q q') : Equivalent q' q := by
  obtain ⟨e, Q, hQ, he, rfl⟩ := h
  exact exists_injOn_map_of_map_eq (g := id) (g' := e) (Q := univ) univ_mem hQ (injOn_id _) he rfl

theorem Equivalent.trans {q q' q'' : Ultrafilter M} (h : Equivalent q q')
    (h' : Equivalent q' q'') : Equivalent q q'' := by
  obtain ⟨e, Q, hQ, he, rfl⟩ := h
  obtain ⟨e', Q', hQ', he', rfl⟩ := h'
  exact ⟨e' ∘ e, Q ∩ e ⁻¹' Q', inter_mem hQ hQ',
    fun x hx y hy hxy ↦ he hx.1 hy.1 (he' hx.2 hy.2 hxy), rfl⟩

theorem mk_iUnion_lt_of_finite {ι : Type} [Finite ι] (hω : ℵ₀ ≤ #M) {C : ι → Set M}
    (hC : ∀ i, #(C i) < #M) : #(⋃ i, C i) < #M := by
  classical
  have := Fintype.ofFinite ι
  have h (s : Finset ι) : #(⋃ i ∈ s, C i : Set M) < #M := by
    induction s using Finset.induction_on with
    | empty => simpa using aleph0_pos.trans_le hω
    | insert a s _ ih =>
      rw [Finset.set_biUnion_insert]
      exact (mk_union_le _ _).trans_lt (add_lt_of_lt hω (hC a) ih)
  simpa using h Finset.univ

/-- There are `2 ^ 2 ^ #M` uniform ultrafilters on an infinite set `M`. -/
theorem two_power_le_mk_uniform [Infinite M] :
    (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #M) ≤ #{q : Ultrafilter M // Uniform q} := by
  classical
  obtain ⟨E, -, hE⟩ := Cardinals.exists_independent_family M
  have hω : ℵ₀ ≤ #M := aleph0_le_mk M
  let 𝒜 (Φ : Set (Set M)) : Set (Set M) :=
    {A | (∃ S ∈ Φ, A = E S) ∨ (∃ S ∉ Φ, A = (E S)ᶜ) ∨ #(Aᶜ : Set M) < #M}
  have hfip (Φ) (t : Finset (Set M)) (ht : (t : Set (Set M)) ⊆ 𝒜 Φ) :
      (⋂₀ (t : Set (Set M))).Nonempty := by
    have h1 (A : t) : ∃ P N : Finset (Set M), ∃ C : Set M, (∀ S ∈ P, S ∈ Φ) ∧
        (∀ S ∈ N, S ∉ Φ) ∧ #C < #M ∧
        ((⋂ s ∈ P, E s) ∩ (⋂ s ∈ N, (E s)ᶜ)) \ C ⊆ A.val := by
      have h0 : #(∅ : Set M) < #M := by simpa using aleph0_pos.trans_le hω
      rcases ht A.property with ⟨S, hS, hA⟩ | ⟨S, hS, hA⟩ | hA
      · exact ⟨{S}, ∅, ∅, by simpa using hS, by simp, h0, by simp [hA]⟩
      · exact ⟨∅, {S}, ∅, by simp, by simpa using hS, h0, by simp [hA]⟩
      · exact ⟨∅, ∅, (A.val)ᶜ, by simp, by simp, hA, by simp [compl_eq_univ_sdiff]⟩
    choose P N C hP hN hC hA using h1
    let P' := Finset.univ.biUnion P
    let N' := Finset.univ.biUnion N
    have hd : Disjoint P' N' := by
      rw [Finset.disjoint_left]
      intro S hS hS'
      obtain ⟨A, -, hA⟩ := Finset.mem_biUnion.1 hS
      obtain ⟨A', -, hA'⟩ := Finset.mem_biUnion.1 hS'
      exact hN A' S hA' (hP A S hA)
    have hCU : #(⋃ A, C A) < #M :=
      mk_iUnion_lt_of_finite hω hC
    have hne : (((⋂ s ∈ P', E s) ∩ (⋂ s ∈ N', (E s)ᶜ)) \ ⋃ A, C A).Nonempty := by
      by_contra hcon
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hcon
      exact absurd (mk_le_mk_of_subset hcon) (not_le.2 ((hE P' N' hd).symm ▸ hCU))
    obtain ⟨x, ⟨hx1, hx2⟩, hx3⟩ := hne
    refine ⟨x, fun A hAt ↦ hA ⟨A, hAt⟩ ⟨⟨?_, ?_⟩, fun h ↦ hx3 (mem_iUnion.2 ⟨_, h⟩)⟩⟩
    · exact mem_iInter₂.2 fun s hs ↦ mem_iInter₂.1 hx1 s
        (Finset.mem_biUnion.2 ⟨_, Finset.mem_univ _, hs⟩)
    · exact mem_iInter₂.2 fun s hs ↦ mem_iInter₂.1 hx2 s
        (Finset.mem_biUnion.2 ⟨_, Finset.mem_univ _, hs⟩)
  have hex (Φ : Set (Set M)) : ∃ q : Ultrafilter M, 𝒜 Φ ⊆ {A | A ∈ q} := by
    have : NeBot (generate (𝒜 Φ)) := by
      rw [generate_neBot_iff]
      intro t ht htf
      have h2 := hfip Φ htf.toFinset (by simpa using ht)
      simpa using h2
    exact ⟨Ultrafilter.of _, fun A hA ↦ Ultrafilter.of_le (generate (𝒜 Φ)) (mem_generate_of_mem hA)⟩
  choose q hq using hex
  have hu (Φ) : Uniform (q Φ) := by
    intro Q hQ
    refine le_antisymm (mk_set_le Q) (not_lt.1 fun hlt ↦ ?_)
    have h1 : Qᶜ ∈ q Φ := hq Φ (Or.inr (Or.inr (by rwa [compl_compl])))
    exact Ultrafilter.compl_mem_iff_notMem.1 h1 hQ
  have hinj : Function.Injective fun Φ ↦ (⟨q Φ, hu Φ⟩ : {q : Ultrafilter M // Uniform q}) := by
    intro Φ Φ' h
    have h1 : q Φ = q Φ' := congrArg Subtype.val h
    ext S
    constructor
    · intro hS
      by_contra hS'
      have h2 : E S ∈ q Φ := hq Φ (Or.inl ⟨S, hS, rfl⟩)
      have h3 : (E S)ᶜ ∈ q Φ' := hq Φ' (Or.inr (Or.inl ⟨S, hS', rfl⟩))
      rw [← h1] at h3
      exact Ultrafilter.compl_mem_iff_notMem.1 h3 h2
    · intro hS
      by_contra hS'
      have h2 : E S ∈ q Φ' := hq Φ' (Or.inl ⟨S, hS, rfl⟩)
      have h3 : (E S)ᶜ ∈ q Φ := hq Φ (Or.inr (Or.inl ⟨S, hS', rfl⟩))
      rw [h1] at h3
      exact Ultrafilter.compl_mem_iff_notMem.1 h3 h2
  simpa using mk_le_of_injective hinj

/-- There is a sequence of pairwise inequivalent uniform ultrafilters. -/
theorem exists_inequivalent [Infinite M] : ∃ q : ℕ → Ultrafilter M, (∀ n, Uniform (q n)) ∧
    ∀ m n, m ≠ n → ¬ Equivalent (q m) (q n) := by
  classical
  have hω : ℵ₀ ≤ #M := aleph0_le_mk M
  have hclass (q : Ultrafilter M) : #{q' | Equivalent q q'} ≤ 2 ^ #M := by
    have h1 : {q' | Equivalent q q'} ⊆ range fun e : M → M ↦ q.map e := by
      rintro _ ⟨e, -, -, -, rfl⟩
      exact mem_range_self e
    refine (mk_le_mk_of_subset h1).trans (mk_range_le.trans ?_)
    rw [← power_def, power_self_eq hω]
  have h2ω : ℵ₀ ≤ 2 ^ #M := hω.trans (cantor _).le
  obtain ⟨q, hq, hne⟩ := exists_seq_of_forall_finset_exists (Uniform (M := M))
    (fun q q' ↦ ¬ Equivalent q q') fun s _ ↦ by
      by_contra hcon
      push Not at hcon
      have h1 : {q : Ultrafilter M | Uniform q} ⊆ ⋃ q ∈ (s : Set (Ultrafilter M)),
          {q' | Equivalent q q'} := by
        intro y hy
        obtain ⟨x, hx, hxy⟩ := hcon y hy
        exact mem_iUnion₂.2 ⟨x, hx, hxy⟩
      have h2 : #(⋃ q ∈ (s : Set (Ultrafilter M)), {q' | Equivalent q q'}) ≤ 2 ^ #M := by
        rw [biUnion_eq_iUnion]
        refine (mk_iUnion_le _).trans (mul_le_of_le h2ω ?_ (ciSup_le' fun q ↦ hclass q))
        exact (lt_aleph0_of_finite _).le.trans h2ω
      exact absurd ((two_power_le_mk_uniform (M := M)).trans
        ((mk_le_mk_of_subset h1).trans h2)) (not_le.2 (cantor _))
  refine ⟨q, hq, fun m n hmn ↦ ?_⟩
  rcases hmn.lt_or_gt with h | h
  · exact hne m n h
  · exact fun h' ↦ hne n m h h'.symm

end TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

end
