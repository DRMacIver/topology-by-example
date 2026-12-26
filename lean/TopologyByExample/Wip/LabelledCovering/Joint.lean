/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Sets which are struck by finitely many traces together

A set `T` of countable ordinals is joint for a finite set `F` if for finitely many nonempty traces
which do not meet `F` there is one member of `T` which is struck by all of them. The sets which are
not joint form an ideal, which contains the bounded sets.

By compactness this is a property of finite subsets of `T`, and it can be expressed in each
transitive model which contains the data.

* `Joint.split`, `Joint.above`: the ideal;
* `JointFor`, `JointFor.strikes`: the finite form;
* `Joint.exists_jointFor`: compactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O e h T A B F D β γ α : ZFSet.{u}}

/-- Finitely many nonempty traces which do not meet `F` strike a common member of `T`. -/
def Joint (O e h T F : ZFSet.{u}) : Prop :=
  ∀ L : Set (Set ZFSet.{u}), L.Finite →
    (∀ W ∈ L, Trace O e h W ∧ W.Nonempty ∧ ∀ η ∈ F, η ∉ W) → ∃ γ ∈ T, ∀ W ∈ L, Strikes e h W γ

theorem Joint.mono (hT : Joint O e h T F) (hs : T ⊆ A) : Joint O e h A F := fun L hL h ↦
  let ⟨γ, h1, h2⟩ := hT L hL h; ⟨γ, hs h1, h2⟩

/-- If a joint set is divided into two parts, then one of them is joint. -/
theorem Joint.split (hT : Joint O e h T F) (hs : ∀ γ ∈ T, γ ∈ A ∨ γ ∈ B) :
    Joint O e h A F ∨ Joint O e h B F := by
  by_contra! hno
  unfold Joint at hno
  push Not at hno
  obtain ⟨⟨L, hL, hLt, h1⟩, L', hL', hLt', h2⟩ := hno
  obtain ⟨γ, hγ, h3⟩ := hT (L ∪ L') (hL.union hL') fun W hW ↦ hW.elim (hLt W) (hLt' W)
  rcases hs γ hγ with h | h
  · obtain ⟨W, hW, h4⟩ := h1 γ h
    exact h4 (h3 W (.inl hW))
  · obtain ⟨W, hW, h4⟩ := h2 γ h
    exact h4 (h3 W (.inr hW))

theorem Joint.nonempty (hT : Joint O e h T F) : ∃ γ, γ ∈ T :=
  let ⟨γ, h, _⟩ := hT ∅ Set.finite_empty fun _ h ↦ h.elim; ⟨γ, h⟩

/-- Bounded sets are not joint. -/
theorem not_joint_of_bounded (hF : F ∈ b3FinSubsetsIn N (aleph1In N)) (hα : α ∈ aleph1In N)
    (hT : ∀ γ ∈ T, γ ∈ α) : ¬ Joint (aleph1In N) e h T F := by
  intro hj
  have hO := aleph1In_mem (M := N)
  have hF' : ∃ β ∈ aleph1In N, α ∈ β ∧ ∀ η ∈ F, η ∈ β := by
    obtain ⟨β, hβ, hb⟩ := exists_finite_bound ((finite_of_mem_fin hO hF).insert α)
      fun x hx ↦ hx.elim (· ▸ hα) (fin_subset hO hF ·)
    exact ⟨β, hβ, hb α (.inl rfl), fun η hη ↦ hb η (.inr hη)⟩
  obtain ⟨β, hβ, hαβ, hFβ⟩ := hF'
  obtain ⟨γ, hγ, hs⟩ := hj {{x | x ∈ aleph1In N ∧ (β ∈ x ∨ β = x)}} (Set.finite_singleton _)
    fun W hW ↦ by
      obtain rfl := Set.mem_singleton_iff.mp hW
      refine ⟨⟨fun x hx ↦ hx.1, fun γ hγ ⟨η, hη, hηγ, _⟩ ↦ ⟨hγ, .inl ?_⟩⟩, ⟨β, hβ, .inr rfl⟩,
        fun η hη h ↦ ?_⟩
      · rcases hη.2 with h | rfl
        exacts [mem_trans_aleph1 hγ h hηγ, hηγ]
      · rcases h.2 with h | rfl
        exacts [ZFSet.mem_asymm h (hFβ η hη), ZFSet.mem_irrefl _ (hFβ _ hη)]
  obtain ⟨η, hη, hηγ, -⟩ := hs _ rfl
  have h1 := mem_trans_aleph1 hβ hηγ (mem_trans_aleph1 hβ (hT γ hγ) hαβ)
  rcases hη.2 with h | rfl
  exacts [ZFSet.mem_asymm h h1, ZFSet.mem_irrefl _ h1]

/-- The end segments of a joint set are joint. -/
theorem Joint.above (hT : Joint (aleph1In N) e h T F) (hF : F ∈ b3FinSubsetsIn N (aleph1In N))
    (hα : α ∈ aleph1In N) (hTO : T ⊆ aleph1In N) :
    Joint (aleph1In N) e h (ZFSet.sep (α ∈ ·) T) F := by
  refine (hT.split (A := insert α α) fun γ hγ ↦ ?_).resolve_left
    (not_joint_of_bounded hF (succ_mem_aleph1 hα) fun _ h ↦ h)
  rcases lt_trichotomy_aleph1 (hTO hγ) hα with h | h | h
  · exact .inl (ZFSet.mem_insert_of_mem _ h)
  · exact .inl (h ▸ ZFSet.mem_insert _ _)
  · exact .inr (ZFSet.mem_sep.mpr ⟨hγ, h⟩)

/-! ### The finite form -/

/-- For each way to assign the members of `T` to the members of the finite set `D` of pairs `(i, β)`
some set of the ordinals assigned to a pair `(i, β)` covers `β`. -/
def JointFor (N : Set ZFSet.{u}) [TransitiveModel N] (e h D F T : ZFSet.{u}) : Prop :=
  ∀ Q ∈ b3FinSubsetsIn N (ZFSet.prod (ZFSet.prod ZFSet.omega (aleph1In N)) (aleph1In N)),
    (∀ γ ∈ T, ∃ c ∈ D, ZFSet.pair c γ ∈ Q) →
      ∃ i ∈ (ZFSet.omega : ZFSet.{u}), ∃ β ∈ aleph1In N, ZFSet.pair i β ∈ D ∧
        ∃ X ∈ b3FinSubsetsIn N (aleph1In N),
          (∀ γ ∈ X, γ ∈ T ∧ ZFSet.pair (ZFSet.pair i β) γ ∈ Q) ∧ CovIn N (aleph1In N) e h F X β

theorem definable_jointFor (he : e ∈ N) (hh : h ∈ N) : Definable3 N (JointFor N e h) := by
  have hO := aleph1In_mem (M := N)
  have h1 := b3FinSubsetsIn_mem hO
  have h2 := b3FinSubsetsIn_mem (prod_mem (prod_mem (omega_mem (M := N)) hO) hO)
  have h3 := definable_covIn he hh
  unfold JointFor
  generalize b3FinSubsetsIn N (ZFSet.prod (ZFSet.prod ZFSet.omega (aleph1In N)) (aleph1In N)) = P
    at *
  tvdef [h3]

/-- The finite form gives a common member for traces which are assigned to the pairs. -/
theorem JointFor.strikes (hj : JointFor N e h D F T) (hi : IsIndexing (aleph1In N) e)
    (hD : D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)))
    (hT : T ∈ b3FinSubsetsIn N (aleph1In N)) {W : ZFSet.{u} → Set ZFSet.{u}}
    (hW : ∀ i β, ZFSet.pair i β ∈ D → Trace (aleph1In N) e h (W (ZFSet.pair i β)) ∧
      β ∈ W (ZFSet.pair i β) ∧ ∀ η ∈ F, η ∉ W (ZFSet.pair i β)) :
    ∃ γ ∈ T, ∀ c ∈ D, Strikes e h (W c) γ := by
  by_contra! hno
  have hO := aleph1In_mem (M := N)
  have hI := prod_mem (omega_mem (M := N)) hO
  choose! c hcD hc using hno
  obtain ⟨Q, hQ, hQm⟩ := exists_fin (M := N) (prod_mem hI hO)
    ((finite_of_mem_fin hO hT).image fun γ ↦ ZFSet.pair (c γ) γ) fun x hx ↦ by
      obtain ⟨γ, hγ, rfl⟩ := hx
      exact ZFSet.pair_mem_prod.mpr ⟨fin_subset hI hD (hcD γ hγ), fin_subset hO hT hγ⟩
  obtain ⟨i, -, β, hβ, hiβ, X, hX, hXm, hcov⟩ := hj Q hQ fun γ hγ ↦
    ⟨c γ, hcD γ hγ, (hQm _).mpr ⟨γ, hγ, rfl⟩⟩
  obtain ⟨h1, h2, h3⟩ := hW i β hiβ
  rcases coversBy_apply ((covIn_iff hi hO (fin_subset hO hX) hβ).mp hcov) h1 h2 with
    ⟨η, hη, hηW⟩ | ⟨γ, hγ, hs⟩
  · exact h3 η hη hηW
  · obtain ⟨hγT, hγQ⟩ := hXm γ hγ
    obtain ⟨γ', hγ', he⟩ := (hQm _).mp hγQ
    obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp he
    exact hc γ' hγ' (h4 ▸ hs)

/-- If each finite set of pairs has a finite subset of `T` as in the finite form, then `T` is
joint. -/
theorem joint_of_jointFor (hi : IsIndexing (aleph1In N) e)
    (hd : ∀ D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)),
      ∃ T' ∈ b3FinSubsetsIn N (aleph1In N), T' ⊆ T ∧ JointFor N e h D F T') :
    Joint (aleph1In N) e h T F := by
  intro L hL hLt
  have hO := aleph1In_mem (M := N)
  have hI := prod_mem (omega_mem (M := N)) hO
  obtain ⟨n, W, rfl⟩ : ∃ (n : ℕ) (W : Fin n → Set ZFSet.{u}), Set.range W = L := by
    obtain ⟨n, f, -, hf⟩ := hL.fin_param
    exact ⟨n, f, hf⟩
  have hb (j : Fin n) := (hLt (W j) ⟨j, rfl⟩).2.1
  choose β hβ using hb
  let c (j : Fin n) := ZFSet.pair (zfNat.{u} j) (β j)
  have hc : Function.Injective c := fun i j h ↦ Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).1)
  obtain ⟨D, hD, hDm⟩ := exists_fin (M := N) hI (Set.finite_range c) fun x hx ↦ by
    obtain ⟨j, rfl⟩ := hx
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (hLt _ ⟨j, rfl⟩).1.subset (hβ j)⟩
  obtain ⟨T', hT', hs, hj⟩ := hd D hD
  obtain ⟨γ, hγ, h1⟩ := hj.strikes hi hD hT' (W := fun x ↦ {η | ∀ j, c j = x → η ∈ W j})
    fun i b hib ↦ by
      obtain ⟨j, he⟩ := (hDm _).mp hib
      have hWj : {η | ∀ j', c j' = ZFSet.pair i b → η ∈ W j'} = W j := Set.ext fun η ↦
        ⟨fun h ↦ h j he, fun h j' he' ↦ hc (he'.trans he.symm) ▸ h⟩
      rw [hWj]
      obtain ⟨h2, -, h3⟩ := hLt _ ⟨j, rfl⟩
      exact ⟨h2, (ZFSet.pair_inj.mp he).2 ▸ hβ j, h3⟩
  refine ⟨γ, hs hγ, fun V hV ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hV
  have hWj : {η | ∀ j', c j' = c j → η ∈ W j'} = W j := Set.ext fun η ↦
    ⟨fun h ↦ h j rfl, fun h j' he' ↦ hc he' ▸ h⟩
  exact hWj ▸ h1 (c j) ((hDm _).mpr ⟨j, rfl⟩)

/-- A joint set has finite subsets as in the finite form. -/
theorem Joint.exists_jointFor (hT : Joint (aleph1In N) e h T F) (hi : IsIndexing (aleph1In N) e)
    (hTO : T ⊆ aleph1In N) (hD : D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N))) :
    ∃ T' ∈ b3FinSubsetsIn N (aleph1In N), T' ⊆ T ∧ JointFor N e h D F T' := by
  classical
  by_contra! hno
  have hO := aleph1In_mem (M := N)
  have hI := prod_mem (omega_mem (M := N)) hO
  -- a counterexample for each finite subset
  have key (K : Finset {γ // γ ∈ T}) : ∃ W : ZFSet.{u} → Set ZFSet.{u},
      (∀ i β, ZFSet.pair i β ∈ D → Trace (aleph1In N) e h (W (ZFSet.pair i β)) ∧
        β ∈ W (ZFSet.pair i β) ∧ ∀ η ∈ F, η ∉ W (ZFSet.pair i β)) ∧
      ∀ γ ∈ K, ∃ c ∈ D, ¬ Strikes e h (W c) γ := by
    obtain ⟨T', hT', hTm⟩ := exists_fin (M := N) hO (K.finite_toSet.image Subtype.val)
      fun x hx ↦ by
        obtain ⟨γ, -, rfl⟩ := hx
        exact hTO γ.property
    have h1 := hno T' hT' fun x hx ↦ by
      obtain ⟨γ, -, rfl⟩ := (hTm x).mp hx
      exact γ.property
    unfold JointFor at h1
    push Not at h1
    obtain ⟨Q, hQ, hQT, h1⟩ := h1
    have h2 (i β : ZFSet.{u}) (hiβ : ZFSet.pair i β ∈ D) : ∃ W, Trace (aleph1In N) e h W ∧ β ∈ W ∧
        (∀ η ∈ F, η ∉ W) ∧ ∀ γ ∈ T', ZFSet.pair (ZFSet.pair i β) γ ∈ Q → ¬ Strikes e h W γ := by
      obtain ⟨hiω, hβ⟩ := ZFSet.pair_mem_prod.mp (fin_subset hI hD hiβ)
      have hX := fin_sep hO hT' (fun γ ↦ ZFSet.pair (ZFSet.pair i β) γ ∈ Q)
      have h3 := h1 i hiω β hβ hiβ _ hX fun γ hγ ↦ ZFSet.mem_sep.mp hγ
      rw [covIn_iff hi hO (fin_subset hO hX) hβ] at h3
      unfold CoversBy Covers at h3
      push Not at h3
      obtain ⟨W, h4, h5, h6, h7⟩ := h3
      exact ⟨W, h4, h5, h6, fun γ hγ hQ ↦ h7 γ (ZFSet.mem_sep.mpr ⟨hγ, hQ⟩)⟩
    choose! W hW using h2
    let V (x : ZFSet.{u}) : Set ZFSet.{u} := {η | ∀ i β, x = ZFSet.pair i β → η ∈ W i β}
    have hV (i β : ZFSet.{u}) : V (ZFSet.pair i β) = W i β := Set.ext fun η ↦
      ⟨fun h ↦ h i β rfl, fun h i' β' he ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h⟩
    refine ⟨V, fun i β hiβ ↦ ?_, fun γ hγ ↦ ?_⟩
    · rw [hV]
      exact ⟨(hW i β hiβ).1, (hW i β hiβ).2.1, (hW i β hiβ).2.2.1⟩
    · have hγT := (hTm γ).mpr ⟨γ, hγ, rfl⟩
      obtain ⟨c, hc, hcQ⟩ := hQT γ hγT
      obtain ⟨i, -, β, -, rfl⟩ := ZFSet.mem_prod.mp (fin_subset hI hD hc)
      exact ⟨_, hc, hV i β ▸ (hW i β hc).2.2.2 γ hγT hcQ⟩
  choose W hW hWK using key
  let U : Ultrafilter (Finset {γ // γ ∈ T}) := Ultrafilter.of atTop
  have hU : (U : Filter (Finset {γ // γ ∈ T})) ≤ atTop := Ultrafilter.of_le atTop
  have hfin := hi.finiteToOne
  have hDf := finite_of_mem_fin hI hD
  obtain ⟨γ, hγ, hs⟩ := hT ((fun c ↦ limitSet U fun K ↦ W K c) '' {c | c ∈ D}) (hDf.image _)
    fun V hV ↦ by
      obtain ⟨c, hc, rfl⟩ := hV
      obtain ⟨i, -, β, -, rfl⟩ := ZFSet.mem_prod.mp (fin_subset hI hD hc)
      refine ⟨isTrace_limitSet hfin (.of_forall fun K ↦ (hW K i β hc).1),
        ⟨β, .of_forall fun K ↦ (hW K i β hc).2.1⟩, fun η hη h ↦ ?_⟩
      obtain ⟨K, hK⟩ := h.exists
      exact (hW K i β hc).2.2 η hη hK
  have h1 : ∀ᶠ K in (U : Filter (Finset {γ // γ ∈ T})), ∀ c ∈ {c | c ∈ D},
      Strikes e h (W K c) γ := hDf.eventually_all.mpr fun c hc ↦ by
    obtain ⟨i, -, β, -, rfl⟩ := ZFSet.mem_prod.mp (fin_subset hI hD hc)
    exact eventually_hits_of_limitSet hfin (.of_forall fun K ↦ (hW K i β hc).1.subset) (hTO hγ)
      (hs _ ⟨_, hc, rfl⟩)
  obtain ⟨K, h2, h3⟩ := (h1.and (hU (eventually_ge_atTop {⟨γ, hγ⟩}))).exists
  obtain ⟨c, hc, h4⟩ := hWK K ⟨γ, hγ⟩ (h3 (Finset.mem_singleton_self _))
  exact h4 (h2 c hc)

/-- A joint set has the covering property for the set `F`. -/
theorem Joint.works (hT : Joint (aleph1In N) e h T F) (hi : IsIndexing (aleph1In N) e)
    (hTO : T ⊆ aleph1In N) : ∀ β ∈ aleph1In N, ∃ T' ∈ b3FinSubsetsIn N (aleph1In N), T' ⊆ T ∧
      CoversBy (aleph1In N) e h F T' β := by
  intro β hβ
  refine exists_finite_of_covers hi aleph1In_mem hTO hβ fun W hW hβW ↦ ?_
  by_cases hF : ∃ η ∈ F, η ∈ W
  · exact .inl hF
  push Not at hF
  obtain ⟨γ, hγ, hs⟩ := hT {W} (Set.finite_singleton W) fun V hV ↦ by
    obtain rfl := Set.mem_singleton_iff.mp hV
    exact ⟨hW, ⟨β, hβW⟩, hF⟩
  exact .inr ⟨γ, hγ, hs W rfl⟩

end TopologyByExample.IndependentSplitting.Labelled
