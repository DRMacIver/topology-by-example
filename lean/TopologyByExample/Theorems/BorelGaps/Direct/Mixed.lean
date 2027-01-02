/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Model
public import TopologyByExample.Theorems.BorelGaps.Direct.Joint
public import Mathlib.Topology.Bases
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Data.Set.Finite.Lattice

/-!
# Mutual orthogonals cannot have densely mixed colours on a closed set

Suppose two parametrised families are mutual orthogonals. On a closed
subset of their remainder, each point is an accumulation point for one
family. Density of the other colour forces the first colour to be
meagre by the diagonal argument in `Direct.no_refinement`. If both
colours are dense, this contradicts the Baire category theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

namespace Mixed

/-- Inside the open set one can find a point of any prescribed dense
set at which every neighbourhood meets the given subset nonmeagrely. -/
public theorem local_nonmeagre {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    {P V D : Set Y} (hp : ¬IsMeagre P) (hs : P ⊆ V) (hv : IsOpen V) (hd : Dense D) :
    ∃ q ∈ D ∩ V, ∀ W ∈ 𝓝 q, ¬IsMeagre (P ∩ W) := by
  let B := {W ∈ countableBasis Y | IsMeagre (P ∩ W)}
  let E := ⋃ W ∈ B, P ∩ W
  have hc : B.Countable := (countable_countableBasis Y).mono fun _ h ↦ h.1
  have he : IsMeagre E := isMeagre_biUnion hc fun _ h ↦ h.2
  have hr : ¬IsNowhereDense (P \ E) := by
    intro h
    apply hp
    refine (h.isMeagre.union he).mono fun x hx ↦ ?_
    by_cases hx' : x ∈ E
    · exact Or.inr hx'
    exact Or.inl ⟨hx, hx'⟩
  obtain ⟨x, hx, hi⟩ := not_disjoint_iff.mp (mt isNowhereDense_iff_disjoint.mpr hr)
  obtain ⟨q, ⟨hqv, hqi⟩, hqd⟩ :=
    hd.inter_open_nonempty _ (hv.inter isOpen_interior) ⟨x, hs hx.1, hi⟩
  refine ⟨q, ⟨hqd, hqv⟩, fun W hw hm ↦ ?_⟩
  obtain ⟨U, ⟨hu, hqu⟩, huw⟩ :=
    (isBasis_countableBasis Y).nhds_hasBasis.mem_iff.mp hw
  have hub : U ∈ B := ⟨hu, hm.mono (inter_subset_inter_right _ huw)⟩
  obtain ⟨y, hyu, hy, hy'⟩ := mem_closure_iff.mp (interior_subset hqi) U
    ((isBasis_countableBasis Y).isOpen hu) hqu
  exact hy' (mem_biUnion hub ⟨hy, hyu⟩)

private abbrev Code := ℕ → ℕ
private abbrev Cube := ℕ → Bool

variable {X : Type*} {p : X → Cube} {F : Set Cube} {f : Code → Set X}

/-- Accumulation points in the current patch of the subspace,
witnessed by the current set of codes. -/
private def trace (p : X → Cube) (F : Set Cube) (f : Code → Set X)
    (V : Set Cube) (U : Set Code) : Set F :=
  {z | z.val ∈ V ∧ ∃ a ∈ U, Acc p (f a) z.val}

/-- Restrict the first code by one coordinate, forcing a fresh label
while retaining a nonmeagre trace. -/
private theorem refine_trace [Countable X] {V : Set Cube} {U : Set Code}
    {L : Set X} (n : ℕ) (hv : IsOpen V) (hl : L.Finite)
    (hp : ¬ IsMeagre (trace p F f V U)) :
    ∃ (d : X) (k : ℕ), d ∉ L ∧ p d ∈ V ∧
      ¬ IsMeagre (trace p F f V {a ∈ U | a n = k ∧ d ∈ f a}) := by
  let T := fun r : X × ℕ ↦ trace p F f V {a ∈ U | a n = r.2 ∧ r.1 ∈ f a}
  let H := {r : X × ℕ | r.1 ∉ L ∧ p r.1 ∈ V}
  have ht : ¬ IsMeagre (⋃ r ∈ H, T r) := by
    intro hm
    apply hp
    apply hm.mono
    rintro z ⟨hz, a, ha, hacc⟩
    obtain ⟨d, ⟨hd, hdv⟩, hdl⟩ :=
      (hacc V (hv.mem_nhds hz)).exists_notMem_finite hl
    exact mem_biUnion (show (d, a n) ∈ H from ⟨hdl, hdv⟩)
      ⟨hz, a, ⟨ha, rfl, hd⟩, hacc⟩
  obtain ⟨r, ⟨hl', hv'⟩, ht'⟩ := exists_of_not_isMeagre_biUnion (to_countable H) ht
  exact ⟨r.1, r.2, hl', hv', ht'⟩

/-- Sets in the orthogonal supported in shrinking neighbourhoods of a point
outside the first colour can be united, with one extra label. -/
public theorem insert_union_mem {p : X → ℕ → Bool} {J : Set (Set X)}
    {q : ℕ → Bool} (hq : ∀ A ∈ J, ¬ Acc p A q)
    {V : ℕ → Set (ℕ → Bool)} (hv : (𝓝 q).HasAntitoneBasis V) {B : ℕ → Set X}
    (hb : ∀ m, B m ∈ orth J) (hs : ∀ m, B m ⊆ p ⁻¹' V m) (d : X) :
    insert d (⋃ m, B m) ∈ orth J := by
  intro A hA
  have ha := hq A hA
  simp only [Acc, Set.Infinite, not_forall, not_not] at ha
  obtain ⟨U, hu, hf⟩ := ha
  obtain ⟨n, hn⟩ := hv.mem_iff.mp hu
  have he : (⋃ m ∈ Iio n, B m ∩ A).Finite :=
    (finite_Iio n).biUnion fun m _ ↦ hb m A hA
  refine ((he.union hf).insert d).subset ?_
  rintro x ⟨hx, hxa⟩
  rcases hx with rfl | hx
  · exact mem_insert _ _
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  apply mem_insert_of_mem
  rcases lt_or_ge m n with h | h
  · exact Or.inl (mem_biUnion h ⟨hm, hxa⟩)
  exact Or.inr ⟨hxa, hn (hv.antitone h (hs m hm))⟩

/-- A nonmeagre trace with dense complement gives all the refinements
of the diagonal argument without any parametrisation of the orthogonal. -/
public theorem refinement_of_nonmeagre {X : Type*} [Countable X]
    {p : X → ℕ → Bool} {F : Set (ℕ → Bool)} {f : (ℕ → ℕ) → Set X}
    (hd : Dense {z : F | ∀ a, ¬ Acc p (f a) z.val})
    (h : ¬ IsMeagre {z : F | ∃ a, Acc p (f a) z.val}) :
    ∃ P : Set (ℕ → ℕ) → Set X → Prop,
      (∃ U K, P U K) ∧ (∀ U K, P U K → U.Nonempty) ∧
      ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
        ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
          (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
          ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
            insert d (⋃ m, B m) ∈ orth (range f) := by
  let P (U : Set Code) (K : Set X) :=
    ∃ V, IsOpen V ∧ K = p ⁻¹' V ∧ ¬ IsMeagre (trace p F f V U)
  refine ⟨P, ?_, ?_, ?_⟩
  · refine ⟨univ, p ⁻¹' univ, univ, isOpen_univ, rfl, fun hm ↦ h ?_⟩
    apply hm.mono
    rintro z ⟨a, ha⟩
    exact ⟨mem_univ _, a, mem_univ _, ha⟩
  · rintro U K ⟨V, _, _, ht⟩
    obtain ⟨_, _, a, ha, _⟩ := nonempty_of_not_isMeagre ht
    exact ⟨a, ha⟩
  rintro U K ⟨V, hv, rfl, ht⟩ L hl n
  obtain ⟨d, k, hdl, hdv, ht'⟩ := refine_trace n hv hl ht
  let W := {a ∈ U | a n = k ∧ d ∈ f a}
  have hs : trace p F f V W ⊆ ((↑) : F → Cube) ⁻¹' V := fun _ h ↦ h.1
  obtain ⟨z, ⟨hz, -⟩, hzp⟩ :=
    local_nonmeagre ht' hs (hv.preimage continuous_subtypeVal) hd
  obtain ⟨R, hr, hb⟩ := (nhds_basis_opens z.val).exists_antitone_subbasis
  refine ⟨d, hdv, hdl, k, fun m ↦ p ⁻¹' (V ∩ R m), fun m ↦
    ⟨fun _ h ↦ h.1, V ∩ R m, hv.inter (hr m).2, rfl, ?_⟩, ?_⟩
  · intro hm
    apply hzp (((↑) : F → Cube) ⁻¹' R m)
      ((hr m).2.preimage continuous_subtypeVal |>.mem_nhds (hr m).1)
    apply hm.mono
    exact fun _ h ↦ ⟨⟨h.1.1, h.2⟩, h.1.2⟩
  intro B hB hsub
  refine insert_union_mem (q := z.val) (p := p) ?_ hb hB (fun m _ h ↦ (hsub m h).2) d
  rintro _ ⟨a, rfl⟩
  exact hz a

/-- In any subspace where points avoiding all accumulations of the
first family are dense, its accumulation points form a meagre set.
Only closed membership tests are needed on the two parametrisations. -/
public theorem isMeagre_acc_of_dense_compl {X : Type*} [Countable X]
    {p : X → ℕ → Bool} {F : Set (ℕ → Bool)} {f g : (ℕ → ℕ) → Set X}
    (hf : ∀ x, IsClosed {a | x ∈ f a}) (hg : ∀ x, IsClosed {b | x ∈ g b})
    (ho : range g = orth (range f)) (hd : Dense {z : F | ∀ a, ¬ Acc p (f a) z.val}) :
    IsMeagre {z : F | ∃ a, Acc p (f a) z.val} := by
  by_contra h
  obtain ⟨P, h₀, hn, hs⟩ := refinement_of_nonmeagre hd h
  exact Direct.no_refinement hf hg ho P h₀ hn hs

end Mixed

open Mixed in
/-- If each colour is witnessed by accumulation points of its family,
no nonempty closed set in the remainder can have both colours dense. -/
public theorem mixed_false {X : Type*} [Countable X] {p : X → ℕ → Bool}
    {I : Bool → Set (Set X)} {C : Bool → Set (ℕ → Bool)}
    (ho : ∀ i, orth (I i) = I (!i))
    (he : ∀ i A, A ∈ I i ↔ ∀ z, Acc p A z → z ∈ C i)
    (hd : Disjoint (C true) (C false))
    (hp : ∀ i, ∃ f : (ℕ → ℕ) → Set X, range f = I i ∧ ∀ x : X, IsClopen {a | x ∈ f a})
    (F : Set (ℕ → Bool)) (hF : IsClosed F) (hn : F.Nonempty)
    (hc : ∀ i, F ⊆ closure (F ∩ C i))
    (hw : ∀ i z, z ∈ C i → ∃ A ∈ I i, Acc p A z)
    (ht : ∀ z ∈ F, ∃ i, z ∈ C i) : False := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  have hm (i : Bool) : IsMeagre {z : F | z.val ∈ C i} := by
    obtain ⟨f, hf, hf'⟩ := hp i
    obtain ⟨g, hg, hg'⟩ := hp (!i)
    have hsep : Disjoint (C i) (C (!i)) := by
      cases i
      · exact hd.symm
      exact hd
    have hdense : Dense {z : F | ∀ a, ¬ Acc p (f a) z.val} := by
      apply Subtype.dense_iff.mpr
      refine (hc (!i)).trans (closure_mono ?_)
      rintro z ⟨hz, hc'⟩
      refine ⟨⟨z, hz⟩, fun a h ↦ ?_, rfl⟩
      have hm : f a ∈ I i := hf ▸ mem_range_self a
      exact disjoint_left.mp hsep ((he i _).mp hm z h) hc'
    have horth : range g = orth (range f) := by rw [hf, ho, hg]
    apply (isMeagre_acc_of_dense_compl (fun x ↦ (hf' x).isClosed)
      (fun x ↦ (hg' x).isClosed) horth hdense).mono
    intro z hz
    obtain ⟨A, ha, ha'⟩ := hw i z.val hz
    rw [← hf] at ha
    obtain ⟨a, rfl⟩ := ha
    exact ⟨a, ha'⟩
  apply not_isMeagre_of_isOpen (isOpen_univ : IsOpen (univ : Set F))
    ⟨⟨_, hn.choose_spec⟩, mem_univ _⟩
  apply (isMeagre_iUnion hm).mono
  exact fun z _ ↦ mem_iUnion.mpr (ht z.val z.property)

end TopologyByExample.Alpha.Transversal.Separation
