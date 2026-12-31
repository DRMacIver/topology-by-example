/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.PlaneColoring
import all TopologyByExample.OpenProblems.Resolved.PlaneMatching
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness

/-!
# Hereditary metacompactness of the square of a function space

Under CH the union of planes used for TBE-OP-11242 can be chosen so
that every point-finite family of nonempty open sets in the square of
its function space is countable. The square has an uncountable discrete
subspace, so some open subspace is not metacompact. This refutes
TBE-OP-3905 under CH.

The finite induction on columns adapts the proof in `PlaneColoring`, and the use of
repeated patterns follows `PlaneMatching`. Both were written by
Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PlaneSquares

open TkachukCpOpenProblems PlaneSpace PlaneColoring

/-- For any disjoint sequence of tuples, every sufficiently late tuple
realizes a prescribed matrix against infinitely many terms of the sequence. -/
private def Matches (c : OmegaOne → OmegaOne → ℕ) : Prop :=
  ∀ (k : ℕ) (a : ℕ → Fin k → OmegaOne), Disj a → ∃ ξ : OmegaOne,
    ∀ b : Fin k → OmegaOne, Injective b → (∀ i, ξ < b i) →
      ∀ H : Fin k → Fin k → ℕ, {n | ∀ i j, c (a n i) (b j) = H i j}.Infinite

private theorem matches_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ c, Matches c := by
  classical
  obtain ⟨e, he⟩ := exists_listing hCH
  obtain ⟨d, hd⟩ := exists_columns e
  refine ⟨fun α β => d β α, fun k a ha => ?_⟩
  obtain ⟨ξ, hξ⟩ := he ⟨k, a⟩
  refine ⟨ξ, fun b hb hξb H => ?_⟩
  have key (T : Finset (Fin k)) :
      {n | ∀ j ∈ T, ∀ i, d (b j) (a n i) = H i j}.Infinite := by
    refine Finset.induction_on_max_value b T ?_ fun j T hj hle ih => ?_
    · simpa only [Finset.notMem_empty, false_implies, implies_true, ofPred_true] using
        infinite_univ
    have hcol : ∀ (q : Σ k, ℕ → Fin k → OmegaOne), q = ⟨k, a⟩ → e ξ = q →
        ∀ L : List (OmegaOne × (Fin k → ℕ)), (∀ p ∈ L, p.1 < b j) →
        (Meets d a L).Infinite → ∀ h : Fin k → ℕ, (Meets d a ((b j, h) :: L)).Infinite := by
      rintro _ rfl hq
      have h := hd (b j) ξ (hξb j)
      rw [hq] at h
      exact h ha
    have h := hcol _ rfl hξ (T.toList.map fun l => (b l, fun i => H i l)) ?_ ?_
      fun i => H i j
    · refine h.mono fun n hn l hl i => ?_
      rcases Finset.mem_insert.mp hl with rfl | hl
      · exact hn _ List.mem_cons_self i
      · exact hn _ (List.mem_cons_of_mem _
          (List.mem_map.mpr ⟨l, Finset.mem_toList.mpr hl, rfl⟩)) i
    · intro p hp
      obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hp
      have hl := Finset.mem_toList.mp hl
      exact (hle l hl).lt_of_ne fun h => hj (hb h ▸ hl)
    · refine ih.mono fun n hn p hp i => ?_
      obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hp
      exact hn l (Finset.mem_toList.mp hl) i
  refine (key Finset.univ).mono ?_
  intro n hn i j
  exact hn j (Finset.mem_univ j) i

/-- Thin an unbounded set so that its finite tuples are disjoint. -/
private theorem blocks {k : ℕ} (a : OmegaOne → Fin k → OmegaOne) (S : Set OmegaOne)
    (hu : ∀ ξ, ∃ α ∈ S, ξ < α) (hl : ∀ α ∈ S, ∀ j, α ≤ a α j)
    (hi : ∀ α ∈ S, Injective (a α)) :
    ∃ u : OmegaOne → OmegaOne, Injective u ∧ (∀ i, u i ∈ S) ∧
      ∀ v : ℕ → OmegaOne, Injective v → Disj (fun n => a (u (v n))) := by
  classical
  have step (i : OmegaOne) (t : ∀ j < i, OmegaOne) : ∃ α ∈ S,
      ∀ j (h : j < i), t j h < α ∧ ∀ r, a (t j h) r < α := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable
      (countable_iUnion fun j : Iio i => (countable_range (a (t j.val j.property))).insert
        (t j.val j.property))
    obtain ⟨α, hα, hmα⟩ := hu m
    refine ⟨α, hα, fun j h => ⟨?_, fun r => ?_⟩⟩
    · exact (hm (mem_iUnion.mpr ⟨⟨j, h⟩, mem_insert _ _⟩)).trans_lt hmα
    · exact (hm (mem_iUnion.mpr ⟨⟨j, h⟩, mem_insert_of_mem _ (mem_range_self r)⟩)).trans_lt hmα
  choose g hg ht using step
  let u : OmegaOne → OmegaOne := wellFounded_lt.fix g
  have eq (i) : u i = g i fun j _ => u j := wellFounded_lt.fix_eq g i
  have hs (i) : u i ∈ S := (eq i).symm ▸ hg i _
  have lt {j i} (h : j < i) : u j < u i ∧ ∀ r, a (u j) r < u i := by
    rw [eq i]
    exact ht i (fun l _ => u l) j h
  refine ⟨u, StrictMono.injective (fun _ _ h => (lt h).1), hs, ?_⟩
  rintro v hv ⟨m, r⟩ ⟨n, s⟩ h
  change a (u (v m)) r = a (u (v n)) s at h
  rcases lt_trichotomy (v m) (v n) with hmn | hmn | hmn
  · exact ((lt hmn).2 r |>.trans_le (hl _ (hs _) s)).ne.elim h
  · obtain rfl := hv hmn
    rw [hi _ (hs _) h]
  · exact ((lt hmn).2 s |>.trans_le (hl _ (hs _) r)).ne.elim h.symm

private abbrev E (c : OmegaOne → OmegaOne → ℕ) := CpSpace (carrier c)

variable {c : OmegaOne → OmegaOne → ℕ}

/-- After thinning, any infinite sequence of neighbourhoods admits a later
point belonging to infinitely many of them. -/
private theorem thin (h : Matches c) (f : OmegaOne → E c)
    (U : OmegaOne → Set (E c)) (ho : ∀ i, IsOpen (U i)) (hf : ∀ i, f i ∈ U i) :
    ∃ u : OmegaOne → OmegaOne, Injective u ∧ ∀ v : ℕ → OmegaOne, Injective v →
      ∃ β, (∀ n, u (v n) < β) ∧ {n | f β ∈ U (u (v n))}.Infinite := by
  classical
  let T := fun i => (tests_exist (f i) (U i) (ho i) (hf i)).some
  obtain ⟨γ, ⟨k, P⟩, hp⟩ := repeat_pattern f U T
  let S := {α | Valid f U γ α ⟨k, P⟩}
  choose! a ha hb ht using fun α (hα : α ∈ S) => hα.2
  have hu (ξ) : ∃ α ∈ S, ξ < α := by
    obtain ⟨α, hξ, hα⟩ := hp ξ
    exact ⟨α, hα, hξ⟩
  obtain ⟨u, hi, hs, hd⟩ := blocks a S hu hb ha
  refine ⟨u, hi, fun v hv => ?_⟩
  obtain ⟨ξ, hξ⟩ := h k (fun n => a (u (v n))) (hd v hv)
  obtain ⟨ρ, hρ⟩ := OmegaOne.bddAbove_of_countable
    ((countable_iUnion fun n => (countable_range (a (u (v n)))).insert (u (v n))).insert ξ)
  obtain ⟨β, hβ, hρβ⟩ := hu ρ
  have hlt (j) : ρ < a β j := hρβ.trans_le (hb β hβ j)
  refine ⟨β, fun n => (hρ (mem_insert_of_mem _
    (mem_iUnion.mpr ⟨n, mem_insert _ _⟩))).trans_lt hρβ, ?_⟩
  refine (hξ (a β) (ha β hβ) (fun j => (hρ (mem_insert _ _)).trans_lt (hlt j)) P.1).mono ?_
  intro n hn
  apply (ht _ (hs (v n))).1
  refine (ht β hβ).2 (a (u (v n))) (fun i => (hs _).1.trans (hb _ (hs _) i)) ?_ hn
  exact fun i j => (hρ (mem_insert_of_mem _ (mem_iUnion.mpr
    ⟨n, mem_insert_of_mem _ (mem_range_self i)⟩))).trans_lt (hlt j)

private theorem hl (h : Matches c) : HereditarilyLindelofSpace (E c) := by
  by_contra hh
  obtain ⟨f, U, ho, hf, hs⟩ :=
    Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hh
  obtain ⟨u, -, hu⟩ := thin h f U ho hf
  let v := Infinite.natEmbedding OmegaOne
  obtain ⟨β, hβ, hi⟩ := hu v v.injective
  obtain ⟨n, hn⟩ := hi.nonempty
  exact hs _ _ (hβ n) hn

/-- Every uncountable family of open rectangles has an infinite subfamily
with common point. -/
private theorem rectangles (h : Matches c) (W : OmegaOne → Set (E c × E c))
    (ho : ∀ i, IsOpen (W i)) (hne : ∀ i, (W i).Nonempty) :
    ∃ p, {i | p ∈ W i}.Infinite := by
  choose z hz using hne
  choose U hU V hV hw using fun i => mem_nhds_prod_iff.mp ((ho i).mem_nhds (hz i))
  obtain ⟨u, hu, h1⟩ := thin h (fun i => (z i).1) (fun i => interior (U i))
    (fun _ => isOpen_interior) (fun i => mem_interior_iff_mem_nhds.mpr (hU i))
  obtain ⟨w, hw', h2⟩ := thin h (fun i => (z (u i)).2) (fun i => interior (V (u i)))
    (fun _ => isOpen_interior) (fun i => mem_interior_iff_mem_nhds.mpr (hV (u i)))
  let r := Infinite.natEmbedding OmegaOne
  obtain ⟨β, -, hβ⟩ := h2 r r.injective
  let t := Set.Infinite.natEmbedding _ hβ
  let v (n : ℕ) := w (r (t n).val)
  have hv : Injective v := hw'.comp (r.injective.comp (Subtype.val_injective.comp t.injective))
  obtain ⟨α, -, hα⟩ := h1 v hv
  refine ⟨((z α).1, (z (u β)).2), (hα.image (hu.comp hv).injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hw _ ⟨interior_subset hn, interior_subset (t n).property⟩

private theorem bad_square (h : Matches c) : ¬ ∀ T : Set (E c × E c), MetacompactSpace T := by
  intro hm
  obtain ⟨D, hd, hn⟩ := exists_discrete_square c
  have hD : #OmegaOne ≤ #D := by
    have hk : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
    rw [hk, aleph_one_le_iff, aleph0_lt_mk_iff]
    exact not_countable_iff.mp (mt countable_coe_iff.mp hn)
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ D) := hD
  choose U ho hu using fun i : OmegaOne =>
    isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (e i).property
  let T := ⋃ i, U i
  have ht : IsOpen T := isOpen_iUnion ho
  have hi (i) : (e i).val ∈ U i := by
    have : (e i).val ∈ U i ∩ D := by rw [hu]; exact rfl
    exact this.1
  let x (i : OmegaOne) : T := ⟨_, mem_iUnion.mpr ⟨i, hi i⟩⟩
  let V (i : OmegaOne) := (Subtype.val : T → E c × E c) ⁻¹' U i
  have hV : ⋃₀ range V = Set.univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun t => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp t.property
    exact mem_iUnion.mpr ⟨i, hi⟩
  have : MetacompactSpace T := hm T
  obtain ⟨W, hw, he, hf, hr⟩ := MetacompactSpace.pointFinite_refinement (range V)
    (by rintro _ ⟨i, rfl⟩; exact (ho i).preimage continuous_subtypeVal) hV
  have hx (i) : ∃ w : W, x i ∈ w.val := by
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (x i) : x i ∈ ⋃₀ W)
    exact ⟨⟨w, hw⟩, hx⟩
  choose w hwx using hx
  have inj : Injective w := by
    intro i j hij
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hr _ (w j).property
    have aux (l) (hl : x l ∈ (w j).val) : l = k := by
      have ht : (e l).val ∈ U k ∩ D := ⟨hk hl, (e l).property⟩
      rw [hu] at ht
      exact e.injective (Subtype.ext ht)
    exact (aux i (hij ▸ hwx i)).trans (aux j (hwx j)).symm
  obtain ⟨p, hp⟩ := rectangles h (fun i => Subtype.val '' (w i).val)
    (fun i => ht.isOpenMap_subtypeVal _ (hw _ (w i).property))
    (fun i => ⟨_, x i, hwx i, rfl⟩)
  obtain ⟨i, ⟨t, _, rfl⟩⟩ := hp.nonempty
  exact hp (((hf t).preimage inj.injOn).subset fun j hj => by
    obtain ⟨u, hu, he⟩ := hj
    exact show t ∈ (w j).val from Subtype.val_injective he ▸ hu)

/-- TBE-OP-3905 has a negative answer under CH. -/
public theorem op3905 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CpHereditarilyMetacompactSquareHereditarilyMetacompact := by
  obtain ⟨c, hc⟩ := matches_of_ch hCH
  intro h
  refine bad_square hc (h (carrier c) inferInstance fun S => ?_)
  have : HereditarilyLindelofSpace (E c) := hl hc
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp
    (HereditarilyLindelofSpace.isLindelof S)
  have : RegularSpace (CpSpace (carrier c)) := by unfold CpSpace; infer_instance
  have : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
  infer_instance

end TopologyByExample.OpenProblems.Resolved.PlaneSquares
