/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.SparseTwin058

/-!
# Cover selection in P-spaces

On a Lindelöf P-space a diagonal selection from a sequence of ω-covers covers
each compact set in a single selected member. Under σ-relative compactness,
countably many points suffice to prescribe Markov strategies for both ordinary
and compact covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PSpace

open CoverGames

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- A Lindelöf P-space is ω-Lindelöf. -/
theorem omegaLindelof [LindelofSpace X] : CountableSubcover .omega X :=
  countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦
    PSpace.lindelofSpace_pi (Z := fun _ ↦ X)

/-- A countable family of opens covering finite sets also covers every relatively
compact set in one member. -/
private theorem capture {U : Set (Set X)} (hc : U.Countable) (ho : ∀ u ∈ U, IsOpen u)
    (hw : Covers .omega U) {A : Set X}
    (hA : ∀ W : Set (Set X), Legal .point W → ∃ V ⊆ W, V.Finite ∧ A ⊆ ⋃₀ V) :
    ∃ u ∈ U, A ⊆ u := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · exact hw A (Set.toFinite A)
  let I (x : X) := {u ∈ U | x ∈ u}
  let B (x : X) := ⋂ u : I x, (u : Set X)
  have hb (x : X) : IsOpen (B x) := by
    have : Countable (I x) := (hc.mono (show I x ⊆ U from fun _ h ↦ h.1)).to_subtype
    exact PSpace.isOpen_iInter _ fun u ↦ ho _ u.property.1
  have hx (x : X) : x ∈ B x := mem_iInter.mpr fun u ↦ u.property.2
  obtain ⟨V, hv, hf, hcov⟩ := hA (range B) ⟨range_nonempty _, forall_mem_range.mpr hb,
    fun h ↦ (h rfl).elim, by
      rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (hx x)⟩⟩
  choose c hcB using fun v : V ↦ hv v.property
  have : Finite V := hf.to_subtype
  obtain ⟨u, hu, hsub⟩ := hw (range c) (finite_range _)
  refine ⟨u, hu, fun x h ↦ ?_⟩
  obtain ⟨v, hv', hxv⟩ := hcov h
  have hxc : x ∈ B (c ⟨v, hv'⟩) := by rw [hcB]; exact hxv
  exact mem_iInter.mp hxc ⟨u, hu, hsub (mem_range_self _)⟩

private theorem coverCompact {U : Set (Set X)} (hc : U.Countable) (ho : ∀ u ∈ U, IsOpen u)
    (hw : Covers .omega U) : Covers .compact U := by
  intro A hA
  change IsCompact A at hA
  apply capture hc ho hw
  intro W hW
  have hcov : A ⊆ ⋃ w ∈ W, w := by
    intro x _
    obtain ⟨w, hw, h⟩ := hW.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨w, hw, h (mem_singleton x)⟩
  obtain ⟨V, hv, hf, h⟩ := hA.elim_finite_subcover_image (c := id) hW.2.1 hcov
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using h⟩

private theorem diagonal [LindelofSpace X] (U : ℕ → Set (Set X))
    (hU : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ Covers .omega (range f) ∧ Covers .compact (range f) := by
  classical
  let I := {s : Set X // s.Finite}
  choose A ha hs using fun (i : I) n ↦ (hU n).2.2.2 i.val i.property
  let B (i : I) := ⋂ n, A i n
  have hb (i : I) : IsOpen (B i) := PSpace.isOpen_iInter _ fun n ↦ (hU n).2.1 _ (ha i n)
  have hw (s : Set X) (h : s.Finite) : ∃ i, s ⊆ B i :=
    ⟨⟨s, h⟩, subset_iInter fun n ↦ hs ⟨s, h⟩ n⟩
  obtain ⟨J, hc, hcov⟩ := omegaLindelof.thin_omega B hb hw
  obtain ⟨j, hj, -⟩ := hcov ∅ finite_empty
  obtain ⟨p, rfl⟩ := hc.exists_eq_range ⟨j, hj⟩
  let f (n : ℕ) := A (p n) n
  have hf : Covers .omega (range f) := by
    intro s h
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hcov s h
    exact ⟨_, mem_range_self n, hsub.trans (iInter_subset (A (p n)) n)⟩
  exact ⟨f, fun n ↦ ha _ _, hf, coverCompact (countable_range _)
    (forall_mem_range.mpr fun n ↦ (hU n).2.1 _ (ha _ _)) hf⟩

private theorem wins [LindelofSpace X] {k : Kind} (hk : k ≠ .point) :
    Wins k .one .sequence X := by
  classical
  have select (U : ℕ → Set (Set X)) (hU : ∀ n, Legal k (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ Covers k (range f) := by
    cases k with
    | point => exact (hk rfl).elim
    | omega =>
      obtain ⟨f, hf, h, -⟩ := diagonal U hU
      exact ⟨f, hf, h⟩
    | compact =>
      have hw (n : ℕ) : Legal .omega (U n) :=
        ⟨(hU n).1, (hU n).2.1, fun _ ↦ (hU n).2.2.1 hk,
          fun s hs ↦ (hU n).2.2.2 s (Set.Finite.isCompact hs)⟩
      obtain ⟨f, hf, -, h⟩ := diagonal U hw
      exact ⟨f, hf, h⟩
  choose! f hf hcov using select
  refine ⟨fun U n ↦ {f U n}, ?_, fun U hU ↦ ⟨?_, ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf U hU n), _, rfl⟩
  · intro s hs
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := hcov U hU s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, h⟩

/-- A Lindelöf P-space is ω-Rothberger. -/
theorem omegaRothberger [LindelofSpace X] : Wins .omega .one .sequence X :=
  wins (by intro h; cases h)

/-- A Lindelöf P-space is k-Rothberger. -/
theorem kRothberger [LindelofSpace X] : Wins .compact .one .sequence X :=
  wins (by intro h; cases h)

/-- Countably many points suffice for the saturation of their set to be the whole space. -/
theorem countable_specializations [h : SigmaRelative X] :
    ∃ D : Set X, D.Countable ∧ ∀ x, ∃ d ∈ D, x ⤳ d := by
  classical
  have : LindelofSpace X := menger_lindelof markov_of_sigmaRelative.strategic.selection
  obtain ⟨A, hA, ha⟩ := h.out
  have finite (n : ℕ) : ∃ F : Set X, F.Finite ∧ ∀ x ∈ A n, ∃ y ∈ F, x ⤳ y := by
    by_contra! hbad
    let U := {u : Set X | IsOpen u ∧ ¬ A n ⊆ u}
    have hcov : Covers .omega U := by
      intro s hs
      obtain ⟨x, hx, h⟩ := hbad s hs
      exact ⟨(closure ({x} : Set X))ᶜ,
        ⟨isClosed_closure.isOpen_compl, fun hsub ↦ hsub hx (subset_closure (mem_singleton x))⟩,
        fun y hy hcl ↦ h y hy (specializes_iff_mem_closure.mpr hcl)⟩
    obtain ⟨u, hu, -⟩ := hcov ∅ finite_empty
    obtain ⟨V, hv, hc, hw⟩ := (omegaLindelof (X := X)).out U
      ⟨⟨u, hu⟩, fun _ h ↦ h.1, fun _ h ↦ h.2 (subset_univ _), hcov⟩
    obtain ⟨v, hv', hsub⟩ := capture hc (fun _ h ↦ (hv h).1) hw (ha n)
    exact (hv hv').2 hsub
  choose F hf hcov using finite
  refine ⟨⋃ n, F n, countable_iUnion fun n ↦ (hf n).countable, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
  obtain ⟨d, hd, hxd⟩ := hcov n x hn
  exact ⟨d, mem_iUnion.mpr ⟨n, hd⟩, hxd⟩

private theorem specialize_sequence [SigmaRelative X] [Nonempty X] :
    ∃ d : ℕ → X, ∀ x, ∃ n, x ⤳ d n := by
  obtain ⟨D, hc, hd⟩ := countable_specializations (X := X)
  obtain ⟨d, h⟩ := countable_iff_exists_subset_range.mp hc
  refine ⟨d, fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hd x
  obtain ⟨n, rfl⟩ := h hy
  exact ⟨n, hxy⟩

/-- A σ-relatively compact P-space is Markov Rothberger. -/
theorem markovRothberger [SigmaRelative X] : Wins .point .one .current X := by
  rcases isEmpty_or_nonempty X with he | he
  · exact markov_of_countable
  obtain ⟨d, hd⟩ := specialize_sequence (X := X)
  apply markov_of_sequence d
  intro x
  obtain ⟨n, hn⟩ := hd x
  exact ⟨n, specializes_iff_forall_open.mp hn⟩

/-- A σ-relatively compact P-space is Markov k-Rothberger. -/
theorem markovKRothberger [SigmaRelative X] : Wins .compact .one .current X := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hU ↦ ?_⟩
    obtain ⟨u, hu⟩ := (hU 0).1
    exact ((hU 0).2.2.1 (by intro h; cases h) (Subsingleton.elim u univ ▸ hu)).elim
  obtain ⟨d, hd⟩ := specialize_sequence (X := X)
  choose i hi using hd
  have pick (n : ℕ) (U : Set (Set X)) (h : Legal .compact U) :=
    h.2.2.2 (d '' Iic n) (((finite_Iic n).image d).isCompact)
  choose! f hf hs using pick
  refine ⟨fun U n ↦ {f n (U n)}, ?_, fun U hU ↦ ⟨?_, ?_⟩⟩
  · intro U V n he
    simp only [he n rfl]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hU n)), _, rfl⟩
  · have ho (n : ℕ) : IsOpen (f n (U n)) := (hU n).2.1 _ (hf _ _ (hU n))
    have hw : Covers .omega (range fun n ↦ f n (U n)) := by
      intro s h
      change s.Finite at h
      obtain ⟨n, hn⟩ := (h.image i).bddAbove
      refine ⟨_, mem_range_self n, fun x hx ↦ (hi x).mem_open (ho n) ?_⟩
      exact hs n _ (hU n) (mem_image_of_mem d (hn (mem_image_of_mem i hx)))
    intro K hK
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := coverCompact (countable_range _) (forall_mem_range.mpr ho) hw K hK
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, h⟩

end TopologyByExample.PSpace
