/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import Mathlib.Order.Filter.Cocardinal
import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.Theorems.SparseTwin010

/-!
# Closures of open sets of ultrafilters on `ω₁`

* TBE-OP-2596: the closures of two disjoint open sets of uniform ultrafilters on `ω₁` never meet
  in exactly one point; more generally, they are disjoint or have infinitely many common points.
  If there are finitely many common points, none of them is countably complete, so `ω₁` splits
  into countably many sets outside all of them. The two closures are disjoint on each piece, hence
  separated there by a subset of the piece, and the union of these subsets separates the open
  sets.
* TBE-OP-4622: a clopen set `C` of subuniform ultrafilters whose closure adds a point adds at least
  two. Uncountably many disjoint countable sets `X` have all their free ultrafilters in `C`;
  splitting each `X` into two infinite halves splits `C` into two parts, neither of which has a
  subuniform closure.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniformClosures

open BetaNatAndUltrafilters OrdinalCombinatorics

/-- The set `ω₁`. -/
private abbrev W := OrdinalCombinatorics.OmegaOne

private theorem basic {α : Type*} {G : Set (Ultrafilter α)} (hG : IsOpen G) {u : Ultrafilter α}
    (hu : u ∈ G) : ∃ A ∈ u, ∀ v : Ultrafilter α, A ∈ v → v ∈ G := by
  obtain ⟨_, ⟨A, rfl⟩, h, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hG
  exact ⟨A, h, fun v hv => hs hv⟩

private theorem mk_omegaOne : #W = (ℵ₁ : Cardinal.{0}) := by
  simp [W, OrdinalCombinatorics.OmegaOne]

/-- An uncountable set of size at most `ℵ₁` belongs to a uniform ultrafilter. -/
private theorem exists_uniform {S : Set W} (hS : ¬ S.Countable) :
    ∃ u : Ultrafilter W, S ∈ u ∧ ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0}) := by
  have hn : (cocountable ⊓ 𝓟 S : Filter W).NeBot := by
    rw [inf_principal_neBot_iff]
    intro U hU
    rw [mem_cocountable] at hU
    by_contra h
    exact hS (hU.mono (show S ⊆ Uᶜ from fun x hx hxU => h ⟨x, hxU, hx⟩))
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cocountable ⊓ 𝓟 S)
  refine ⟨u, hu.trans inf_le_right (mem_principal_self S), fun A hA => ?_⟩
  refine le_antisymm ((mk_set_le A).trans_eq mk_omegaOne) ?_
  by_contra h
  have hc : A.Countable := by
    rw [← le_aleph0_iff_set_countable]
    exact Order.lt_succ_iff.mp ((not_le.mp h).trans_eq succ_aleph0.symm)
  have : Aᶜ ∈ u := hu.trans inf_le_left (mem_cocountable.mpr (by rwa [compl_compl]))
  exact Ultrafilter.compl_mem_iff_notMem.mp this hA

private theorem not_countable_mem {u : Ultrafilter W}
    (hu : ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})) {A : Set W} (hA : A ∈ u) :
    ¬ A.Countable := by
  intro h
  have := le_aleph0_iff_set_countable.mpr h
  rw [hu A hA] at this
  exact this.not_gt aleph0_lt_aleph_one

/-- A uniform ultrafilter on `ω₁` omits all pieces of some countable partition. -/
private theorem exists_partition {u : Ultrafilter W}
    (hu : ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})) :
    ∃ f : W → ℕ, ∀ n, f ⁻¹' {n} ∉ u := by
  classical
  have hm : BelowMeasurable W := by
    refine BelowMeasurable.of_le (B := Set ℕ) ?_ (BelowMeasurable.of_countable (X := ℕ)).powerset
    rw [mk_omegaOne, mk_set, mk_nat, two_power_aleph0]
    exact aleph_one_le_continuum
  have hc : ¬ CountableInterFilter (u : Filter W) := by
    intro h
    obtain ⟨x, hx⟩ := hm.out u h
    exact not_countable_mem hu hx (countable_singleton x)
  have : ∃ S : Set (Set W), S.Countable ∧ (∀ s ∈ S, s ∈ u) ∧ ⋂₀ S ∉ u := by
    by_contra! h
    exact hc ⟨fun S h₁ h₂ => h S h₁ h₂⟩
  obtain ⟨S, h₁, h₂, h₃⟩ := this
  have hne : S.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact h₃ (by rw [sInter_empty]; exact Filter.univ_mem)
  obtain ⟨A, rfl⟩ := h₁.exists_eq_range hne
  rw [sInter_range] at h₃
  have key (x : W) (hx : x ∉ ⋂ n, A n) : ∃ n, x ∉ A n := by simpa using hx
  refine ⟨fun x => if h : x ∈ ⋂ n, A n then 0 else Nat.find (key x h) + 1, fun n hn => ?_⟩
  rcases n with - | n
  · refine h₃ (mem_of_superset hn fun x hx => ?_)
    by_contra h
    simp only [mem_preimage, mem_singleton_iff, dite_eq_right h] at hx
    omega
  · obtain ⟨x, hx, hxA⟩ := Filter.nonempty_of_mem (inter_mem hn (h₂ _ (mem_range_self n)))
    by_cases h : x ∈ ⋂ n, A n
    · simp only [mem_preimage, mem_singleton_iff, dite_eq_left h] at hx
      omega
    · simp only [mem_preimage, mem_singleton_iff, dite_eq_right h, Nat.add_right_cancel_iff] at hx
      exact Nat.find_spec (key x h) (hx ▸ hxA)

private abbrev U := {u : Ultrafilter W //
  ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})}

private theorem isClosed_uniform :
    IsClosed {u : Ultrafilter W | ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})} := by
  have : {u : Ultrafilter W | ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})} =
      ⋂ (A : Set W) (_ : #A ≠ (ℵ₁ : Cardinal.{0})), {u | A ∈ u}ᶜ := by
    ext u
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, ne_eq]
    exact ⟨fun h A h₁ h₂ => h₁ (h A h₂), fun h A h₁ => by_contra fun h₂ => h A h₂ h₁⟩
  rw [this]
  exact isClosed_iInter fun A => isClosed_iInter fun _ =>
    (ultrafilter_isOpen_basic A).isClosed_compl

private instance : CompactSpace U := isCompact_iff_compactSpace.mp isClosed_uniform.isCompact

private theorem isClopen_star (A : Set W) : IsClopen {u : U | A ∈ u.val} :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

private theorem basicU {G : Set U} (hG : IsOpen G) {u : U} (hu : u ∈ G) :
    ∃ A ∈ u.val, ∀ v : U, A ∈ v.val → v ∈ G := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hG
  obtain ⟨A, hA, h⟩ := basic hV hu
  exact ⟨A, hA, fun v hv => h v hv⟩

/-- Disjoint closed sets of uniform ultrafilters are separated by a subset of `ω₁`. -/
private theorem separate {K L : Set U} (hK : IsClosed K) (hL : IsClosed L) (h : Disjoint K L) :
    ∃ A : Set W, (∀ u ∈ K, A ∈ u.val) ∧ ∀ u ∈ L, A ∉ u.val := by
  classical
  have h₁ (u : K) : ∃ A ∈ u.val.val, ∀ v : U, A ∈ v.val → v ∉ L :=
    basicU hL.isOpen_compl fun hu => h.le_bot ⟨u.property, hu⟩
  choose A hA hAL using h₁
  obtain ⟨t, ht⟩ := hK.isCompact.elim_finite_subcover (fun u : K => {v : U | A u ∈ v.val})
    (fun u => (isClopen_star _).isOpen) fun u hu => mem_iUnion.mpr ⟨⟨u, hu⟩, hA ⟨u, hu⟩⟩
  refine ⟨⋃ u ∈ t, A u, fun u hu => ?_, fun u hu hm => ?_⟩
  · obtain ⟨v, hv, hvu⟩ := mem_iUnion₂.mp (ht hu)
    exact mem_of_superset hvu (subset_biUnion_of_mem (u := A) hv)
  · obtain ⟨v, -, hv⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).mp hm
    exact hAL v u hv hu

/-- A set outside every member of a uniform ultrafilter's countable pieces: gluing. -/
private theorem glue {G : Set U} (hG : IsOpen G) (f : W → ℕ) (C : ℕ → Set W)
    (hC : ∀ n, ∀ u ∈ G, f ⁻¹' {n} ∈ u.val → C n ∈ u.val) {u : U} (hu : u ∈ G) :
    {x | x ∈ C (f x)} ∈ u.val := by
  obtain ⟨A, hA, h⟩ := basicU hG hu
  have hn (n : ℕ) : ((A ∩ f ⁻¹' {n}) \ C n).Countable := by
    by_contra hc
    obtain ⟨v, hv, hvu⟩ := exists_uniform hc
    have h₁ := hC n ⟨v, hvu⟩ (h ⟨v, hvu⟩ (mem_of_superset hv fun x hx => hx.1.1))
      (mem_of_superset hv fun x hx => hx.1.2)
    obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem hv h₁)
    exact hx.2 hx'
  by_contra hm
  have h₂ := inter_mem hA (Ultrafilter.compl_mem_iff_notMem.mpr hm)
  refine not_countable_mem u.property h₂ ((countable_iUnion hn).mono fun x hx => ?_)
  exact mem_iUnion.mpr ⟨f x, ⟨hx.1, rfl⟩, hx.2⟩

/-- If the closures of two open sets of uniform ultrafilters on `ω₁` have only finitely many common
points, then they are disjoint. -/
theorem closure_inter_closure_eq_empty
    {G₁ G₂ : Set {u : Ultrafilter OrdinalCombinatorics.OmegaOne //
      ∀ A : Set OrdinalCombinatorics.OmegaOne, A ∈ u → #A = (ℵ₁ : Cardinal.{0})}}
    (h₁ : IsOpen G₁) (h₂ : IsOpen G₂) (hfin : (closure G₁ ∩ closure G₂).Finite) :
    closure G₁ ∩ closure G₂ = ∅ := by
  classical
  by_contra hne
  obtain ⟨p, hp'⟩ := ne_empty_iff_nonempty.mp hne
  have hfin' : Finite ↥(closure G₁ ∩ closure G₂) := hfin.to_subtype
  choose g hg using fun u : ↥(closure G₁ ∩ closure G₂) => exists_partition u.val.property
  obtain ⟨e, he⟩ := exists_injective_nat (↥(closure G₁ ∩ closure G₂) → ℕ)
  let f (x : W) : ℕ := e fun u => g u x
  have hf (u : ↥(closure G₁ ∩ closure G₂)) (n : ℕ) : f ⁻¹' {n} ∉ u.val.val := by
    intro hn
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hn
    refine hg u (g u x) (mem_of_superset hn fun y hy => ?_)
    exact congrFun (he ((mem_singleton_iff.mp hy).trans (mem_singleton_iff.mp hx).symm)) u
  have hs (n : ℕ) : ∃ A : Set W, (∀ u ∈ closure G₁ ∩ {u : U | f ⁻¹' {n} ∈ u.val}, A ∈ u.val) ∧
      ∀ u ∈ closure G₂ ∩ {u : U | f ⁻¹' {n} ∈ u.val}, A ∉ u.val := by
    refine separate (isClosed_closure.inter (isClopen_star _).isClosed)
      (isClosed_closure.inter (isClopen_star _).isClosed) (disjoint_left.mpr ?_)
    rintro u ⟨hu₁, hu⟩ ⟨hu₂, -⟩
    exact hf ⟨u, hu₁, hu₂⟩ n hu
  choose C hC₁ hC₂ using hs
  have g₁ : closure G₁ ⊆ {u : U | {x | x ∈ C (f x)} ∈ u.val} :=
    closure_minimal (fun u hu => glue h₁ f C (fun n v hv hn =>
      hC₁ n v ⟨subset_closure hv, hn⟩) hu) (isClopen_star _).isClosed
  have g₂ : closure G₂ ⊆ {u : U | {x | x ∈ (C (f x))ᶜ} ∈ u.val} :=
    closure_minimal (fun u hu => glue h₂ f (fun n => (C n)ᶜ) (fun n v hv hn =>
      Ultrafilter.compl_mem_iff_notMem.mpr (hC₂ n v ⟨subset_closure hv, hn⟩)) hu)
      (isClopen_star _).isClosed
  obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem (g₁ hp'.1) (g₂ hp'.2))
  exact hx' hx

/-- TBE-OP-2596: no two disjoint open sets of uniform ultrafilters on `ω₁` have closures meeting
in a single point. -/
theorem op2596 : ¬ TwoOpenSetsUOmega1SingleCommonClosurePoint := by
  rintro ⟨G₁, G₂, h₁, h₂, -, p, hp⟩
  have h := closure_inter_closure_eq_empty h₁ h₂ (hp ▸ finite_singleton p)
  exact notMem_empty p (h ▸ hp ▸ mem_singleton p)

/-! ### Subuniform ultrafilters -/

private abbrev R := BetaDiscreteRemainder W

private def Sub (u : R) : Prop := ∃ A : Set W, A ∈ u.val ∧ #A < (ℵ₁ : Cardinal.{0})

private theorem lt_aleph_one_iff {A : Set W} : #A < (ℵ₁ : Cardinal.{0}) ↔ A.Countable := by
  rw [← succ_aleph0, Order.lt_succ_iff, le_aleph0_iff_set_countable]

private theorem isClosed_free : IsClosed {u : Ultrafilter W | ∀ x, u ≠ pure x} := by
  have : {u : Ultrafilter W | ∀ x, u ≠ pure x} =
      ⋂ x : W, {u | ({x} : Set W) ∈ u}ᶜ := by
    ext u
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff]
    refine forall_congr' fun x => not_congr ⟨?_, fun h => ?_⟩
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · exact (Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) h).elim fun y hy => by
        rw [hy.2, mem_singleton_iff.1 hy.1]
  rw [this]
  exact isClosed_iInter fun x => (ultrafilter_isOpen_basic _).isClosed_compl

private instance : CompactSpace R := isCompact_iff_compactSpace.mp isClosed_free.isCompact

private theorem isClopen_starR (A : Set W) : IsClopen {u : R | A ∈ u.val} :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

private theorem basicR {G : Set R} (hG : IsOpen G) {u : R} (hu : u ∈ G) :
    ∃ A ∈ u.val, ∀ v : R, A ∈ v.val → v ∈ G := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hG
  obtain ⟨A, hA, h⟩ := basic hV hu
  exact ⟨A, hA, fun v hv => h v hv⟩

private theorem isOpen_sub : IsOpen {u : R | Sub u} := by
  have : {u : R | Sub u} = ⋃ (A : Set W) (_ : #A < (ℵ₁ : Cardinal.{0})),
      {u : R | A ∈ u.val} := by
    ext u
    simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
    exact ⟨fun ⟨A, h₁, h₂⟩ => ⟨A, h₂, h₁⟩, fun ⟨A, h₁, h₂⟩ => ⟨A, h₂, h₁⟩⟩
  rw [this]
  exact isOpen_iUnion fun A => isOpen_iUnion fun _ => (isClopen_starR A).isOpen

private theorem infinite_mem (u : R) {A : Set W} (hA : A ∈ u.val) : A.Infinite := by
  intro h
  obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem h hA
  exact u.property x hx

private theorem exists_free {A : Set W} (hA : A.Infinite) : ∃ u : R, A ∈ u.val := by
  have : (cofinite ⊓ 𝓟 A).NeBot := cofinite_inf_principal_neBot_iff.mpr hA
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 A)
  refine ⟨⟨u, ?_⟩, hu.trans inf_le_right (mem_principal_self A)⟩
  rintro x rfl
  have : ({x} : Set W)ᶜ ∈ (pure x : Ultrafilter W) :=
    hu.trans inf_le_left (finite_singleton x).compl_mem_cofinite
  exact this rfl

/-- If the closure of a set of free ultrafilters consists of subuniform ones, then one countable
set belongs to all of them. -/
private theorem exists_countable_mem {E : Set R} (h : ∀ u ∈ closure E, Sub u) :
    ∃ B : Set W, B.Countable ∧ ∀ u ∈ E, B ∈ u.val := by
  classical
  choose A hA hAc using fun u : closure E => h u u.property
  obtain ⟨t, ht⟩ := isClosed_closure.isCompact.elim_finite_subcover
    (fun u : closure E => {v : R | A u ∈ v.val}) (fun u => (isClopen_starR _).isOpen)
    fun u hu => mem_iUnion.mpr ⟨⟨u, hu⟩, hA ⟨u, hu⟩⟩
  refine ⟨⋃ u ∈ t, A u, t.countable_toSet.biUnion fun u _ => lt_aleph_one_iff.mp (hAc u),
    fun u hu => ?_⟩
  obtain ⟨v, hv, hvu⟩ := mem_iUnion₂.mp (ht (subset_closure hu))
  exact mem_of_superset hvu (subset_biUnion_of_mem (u := A) hv)

/-- Members of an uncountable disjoint family of infinite sets cannot all almost lie in one
countable set. -/
private theorem exists_unbounded {C : Set R} {𝒳 : Set (Set W)} (hc : ¬ 𝒳.Countable)
    (hd : 𝒳.PairwiseDisjoint id) (hC : ∀ X ∈ 𝒳, ∀ u : R, X ∈ u.val → u ∈ C)
    (g : 𝒳 → Set W) (hg : ∀ X, g X ⊆ X) (hi : ∀ X, (g X).Infinite) {D : Set W}
    (hD : ∀ X, g X ⊆ D) : ∃ u ∈ closure (C ∩ {u : R | D ∈ u.val}), ¬ Sub u := by
  by_contra! h
  obtain ⟨B, hB, hBu⟩ := exists_countable_mem h
  have hm (X : 𝒳) : (g X ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := exists_free (hi X)
    have := hBu u ⟨hC X X.property u (mem_of_superset hu (hg X)), mem_of_superset hu (hD X)⟩
    exact Filter.nonempty_of_mem (inter_mem hu this)
  choose x hx using hm
  have hinj : Function.Injective fun X : 𝒳 => (⟨x X, (hx X).2⟩ : B) := by
    intro X Y hXY
    by_contra hne
    have := hd X.property Y.property fun he => hne (Subtype.ext he)
    refine disjoint_left.mp this (hg X (hx X).1) ?_
    rw [show x X = x Y from congrArg Subtype.val hXY]
    exact hg Y (hx Y).1
  have := hB.to_subtype
  exact hc (countable_coe_iff.mp hinj.countable)

/-- TBE-OP-4622: the closure of a clopen set of subuniform ultrafilters on `ω₁` does not add
exactly one point. -/
theorem op4622 : ¬ SubuniformOmega1ClopenOnePointClosure := by
  classical
  rintro ⟨C, hsub, hcl, p, hp⟩
  have hsub' : ∀ u ∈ C, Sub u := hsub
  replace hcl : IsClopen ((Subtype.val : {u : R // Sub u} → R) ⁻¹' C) := hcl
  have hpc : p ∈ closure C \ C := hp ▸ mem_singleton p
  have hCo : IsOpen C := by
    have := isOpen_sub.isOpenMap_subtypeVal _ hcl.isOpen
    convert this using 1
    ext u
    exact ⟨fun hu => ⟨⟨u, hsub' u hu⟩, hu, rfl⟩, by rintro ⟨v, hv, rfl⟩; exact hv⟩
  have hnew : ∀ u ∈ closure C, ¬ Sub u → u = p := fun u hu hn => by
    have : u ∈ closure C \ C := ⟨hu, fun h => hn (hsub' u h)⟩
    rwa [hp] at this
  have hpS : ¬ Sub p := by
    intro h
    obtain ⟨F, hF, hFC⟩ := isClosed_induced_iff.mp hcl.isClosed
    have h₁ : C ⊆ F := fun u hu => by
      have : (⟨u, hsub' u hu⟩ : {u : R // Sub u}) ∈ Subtype.val ⁻¹' F := by rw [hFC]; exact hu
      exact this
    have h₂ : (⟨p, h⟩ : {u : R // Sub u}) ∈ Subtype.val ⁻¹' F := closure_minimal h₁ hF hpc.1
    rw [hFC] at h₂
    exact hpc.2 h₂
  obtain ⟨𝒳, hmax⟩ := zorn_subset
    {𝒳 : Set (Set W) | 𝒳.PairwiseDisjoint id ∧
      ∀ X ∈ 𝒳, X.Infinite ∧ X.Countable ∧ ∀ u : R, X ∈ u.val → u ∈ C} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · exact (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun s hs => (hc hs).1
    · rintro X ⟨s, hs, hX⟩
      exact (hc hs).2 X hX)
  have h𝒳 := hmax.prop
  have hunc : ¬ 𝒳.Countable := by
    intro hc
    have hZ : (⋃₀ 𝒳).Countable := hc.sUnion fun X hX => (h𝒳.2 X hX).2.1
    have hZp : (⋃₀ 𝒳)ᶜ ∈ p.val := Ultrafilter.compl_mem_iff_notMem.mpr fun h =>
      hpS ⟨_, h, lt_aleph_one_iff.mpr hZ⟩
    obtain ⟨u, huZ, huC⟩ := mem_closure_iff.mp hpc.1 {u : R | (⋃₀ 𝒳)ᶜ ∈ u.val}
      (isClopen_starR _).isOpen hZp
    obtain ⟨A, hA, hAC⟩ := basicR hCo huC
    obtain ⟨B, hB, hBc⟩ := hsub' u huC
    have hE : A ∩ B ∩ (⋃₀ 𝒳)ᶜ ∈ u.val := inter_mem (inter_mem hA hB) huZ
    have hEi := infinite_mem u hE
    have hins : insert (A ∩ B ∩ (⋃₀ 𝒳)ᶜ) 𝒳 ∈ {𝒳 : Set (Set W) | 𝒳.PairwiseDisjoint id ∧
        ∀ X ∈ 𝒳, X.Infinite ∧ X.Countable ∧ ∀ u : R, X ∈ u.val → u ∈ C} := by
      refine ⟨h𝒳.1.insert fun X hX _ => disjoint_left.mpr fun x hx hxX => hx.2 ⟨X, hX, hxX⟩, ?_⟩
      rintro X (rfl | hX)
      · exact ⟨hEi, (lt_aleph_one_iff.mp hBc).mono fun x hx => hx.1.2, fun v hv =>
          hAC v (mem_of_superset hv fun x hx => hx.1.1)⟩
      · exact h𝒳.2 X hX
    have hmem : A ∩ B ∩ (⋃₀ 𝒳)ᶜ ∈ 𝒳 := hmax.le_of_ge hins (subset_insert _ _) (mem_insert _ _)
    obtain ⟨x, hx⟩ := hEi.nonempty
    exact hx.2 ⟨_, hmem, hx⟩
  choose g hg hgi hgd using fun X : 𝒳 => exists_infinite_subset_infinite_sdiff (h𝒳.2 X X.property).1
  obtain ⟨u, hu, huS⟩ := exists_unbounded hunc h𝒳.1 (fun X hX => (h𝒳.2 X hX).2.2) g hg hgi
    (D := ⋃ X, g X) fun X => subset_iUnion g X
  obtain ⟨v, hv, hvS⟩ := exists_unbounded hunc h𝒳.1 (fun X hX => (h𝒳.2 X hX).2.2)
    (fun X => X \ g X) (fun X => sdiff_subset) hgd (D := (⋃ X, g X)ᶜ) fun X x hx hxg => by
      obtain ⟨Y, hY⟩ := mem_iUnion.mp hxg
      by_cases hXY : X = Y
      · subst hXY
        exact hx.2 hY
      · exact disjoint_left.mp (h𝒳.1 X.property Y.property fun he => hXY (Subtype.ext he))
          hx.1 (hg Y hY)
  have hu' := hnew u (closure_mono inter_subset_left hu) huS
  have hv' := hnew v (closure_mono inter_subset_left hv) hvS
  have h₁ : (⋃ X, g X) ∈ u.val :=
    closure_minimal inter_subset_right (isClopen_starR _).isClosed hu
  have h₂ : (⋃ X, g X)ᶜ ∈ v.val :=
    closure_minimal inter_subset_right (isClopen_starR _).isClosed hv
  rw [hu', ← hv'] at h₁
  exact Ultrafilter.compl_mem_iff_notMem.mp h₂ h₁

end TopologyByExample.OpenProblems.Resolved.UniformClosures
