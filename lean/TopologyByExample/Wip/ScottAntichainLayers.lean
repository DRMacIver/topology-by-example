/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottAntichainTests
import all TopologyByExample.Theorems.ScottRanks
import TopologyByExample.Theorems.CompactBlockers
import TopologyByExample.Theorems.SparseTwin051

/-!
# Selecting minimal points in compact layers

A small exceptional set need not be compact. The finite lower cover
argument first restricts attention to finitely many principal ideals
where all the minimal points are exceptional. In each of these ideals
the compact finite transversal theorem then applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SecondScott

namespace TopologyByExample.OpenProblems.Scott6120.Antichains

variable {X : Type} [TopologicalSpace X]

/-- The minimal points of a layer in the specialisation order. -/
@[expose] def mins (K : Set X) : Set X :=
  {x ∈ K | ∀ y ∈ K, SpecLE y x → y = x}

/-- The principal ideal of a point. -/
@[expose] def down (x : X) := closure ({x} : Set X)

/-- The union of the principal ideals of the designated points. -/
@[expose] def pool (c : ℕ → X) := {x | ∃ i, SpecLE x (c i)}

theorem anti (K : Set X) : IsAntichain SpecLE (mins K) :=
  fun x hx _ hy hn h ↦ hn (hy.2 x hx.1 h)

variable [T0Space X] {K L N : Set X}

theorem min_below (hk : IsCompact K) {x} (hx : x ∈ K) :
    ∃ m ∈ mins K, SpecLE m x := by
  obtain ⟨m, hm, hmx, hmin⟩ := exists_minimal_below hk hx
  exact ⟨m, ⟨hm, hmin⟩, hmx⟩

theorem compact_mins (hk : IsCompact K) : IsCompact (mins K) := by
  apply isCompact_of_finite_subcover
  intro ι U ho h
  have cover : K ⊆ ⋃ i, U i := by
    intro x hx
    obtain ⟨m, hm, hmx⟩ := min_below hk hx
    exact specLE_iff_forall_isOpen.mp hmx _ (isOpen_iUnion ho) (h hm)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho cover
  exact ⟨s, fun _ hx ↦ hs hx.1⟩

/-- Compare one layer to every later layer below all the designated
points. A countable intersection of opens retains all but a small set. -/
private theorem prepare (K : ℕ → Set X) (hk : ∀ i, IsCompact (K i)) (ht : Antitone K)
    {V : Set X} (hv : ∀ i, K i ⊆ V) (c : ℕ → X) (hc : ∀ m, ¬ Obstruction V (c m)) (i : ℕ) :
    ∃ b u : ℕ → Set X, (∀ n, IsOpen (b n)) ∧ (∀ n, IsOpen (u n)) ∧
      #↥(mins (K i) \ ⋂ n, u n) < continuum ∧
      (∀ x ∈ mins (K i), (∀ n, x ∈ u n) → ∀ m, SpecLE x (c m) →
        Tests (mins (K i) ∩ down (c m))) ∧
      ∀ x ∈ mins (K i), (∀ n, x ∈ u n) → ∀ j ≥ i, ∀ y ∈ mins (K j) ∩ pool c,
        (∀ n, x ∈ b n → y ∈ b n) → SpecLE x y := by
  let P (j m : ℕ) := mins (K j) ∩ down (c m)
  have comp (j m) : IsCompact (P j m) := (compact_mins (hk j)).inter_right isClosed_closure
  have ant (j m) : IsAntichain SpecLE (P j m) := fun _ hx _ hy ↦ anti _ hx.1 hy.1
  have sub (j m) : P j m ⊆ V ∩ closure {c m} := fun _ h ↦ ⟨hv _ h.1.1, h.2⟩
  choose B U ho hu hs hself hpair using fun t : ℕ × ℕ ↦
    pair (hc t.1) (comp i t.1) (comp (i+t.2) t.1) (ant i t.1) (ant (i+t.2) t.1)
      (sub i t.1) (sub _ t.1)
      (fun _ hx _ hy ↦ hx.1.2 _ (ht (Nat.le_add_right i _) hy.1.1))
  let b (t : ℕ × ℕ) : ℕ → Set X
    | 0 => (down (c t.1))ᶜ
    | k + 1 => B t k
  have hb (t n) : IsOpen (b t n) := by
    cases n
    · exact isClosed_closure.isOpen_compl
    · exact ho _ _
  obtain ⟨a, ha, hget⟩ := flatten b hb
  obtain ⟨f, hf⟩ := exists_surjective_nat ((ℕ × ℕ) × ℕ)
  let W (n : ℕ) := (down (c (f n).1.1))ᶜ ∪ U (f n).1 (f n).2
  have pass (x) (h : ∀ n, x ∈ W n) (t : ℕ × ℕ) (hx : SpecLE x (c t.1)) :
      ∀ k, x ∈ U t k := by
    intro k
    obtain ⟨n, hn⟩ := hf (t,k)
    have hn' := h n
    unfold W at hn'
    rw [hn] at hn'
    exact hn'.resolve_left (fun he ↦ he hx)
  refine ⟨a, W, ha, fun _ ↦ isClosed_closure.isOpen_compl.union (hu _ _), ?_, ?_, ?_⟩
  · refine (mk_le_mk_of_subset ?_).trans_lt
      (small_union (fun t ↦ P i t.1 \ ⋂ n, U t n) hs)
    intro x hx
    obtain ⟨n, hn⟩ := not_forall.mp (fun h ↦ hx.2 (mem_iInter.mpr h))
    refine mem_iUnion.mpr ⟨(f n).1, ⟨hx.1, ?_⟩, fun h ↦ hn (Or.inr (mem_iInter.mp h _))⟩
    by_contra h
    exact hn (Or.inl h)
  · intro x hx h m hm
    exact hself (m,0) x ⟨hx, hm⟩ (pass x h (m,0) hm)
  rintro x hx hh j hj y ⟨hy, m, hm⟩ hxy
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  have implies (n) : x ∈ b (m,k) n → y ∈ b (m,k) n := by
    obtain ⟨l, hl⟩ := hget (m,k) n
    rw [← hl]
    exact hxy l
  have hxm : SpecLE x (c m) := by
    by_contra no
    exact implies 0 no hm
  exact hpair (m,k) x ⟨hx,hxm⟩ (pass x hh (m,k) hxm) y ⟨hy,hm⟩ fun n ↦ implies (n+1)

variable [ScottTopologySpace X]

private theorem finite_slice (hk : IsCompact K) (hl : IsCompact L) (hlk : L ⊆ interior K)
    (s : X) (hsmall : #↥(mins K ∩ down s) < continuum) :
    ∃ F : Set X, F.Finite ∧ F ⊆ mins K ∩ down s ∧ L ∩ down s ⊆ saturation F := by
  let S := L ∩ down s
  let A (y : S) := down y.val
  have hits (a : ℕ → S) : ∃ x ∈ mins K ∩ down s, ∃ᶠ n in atTop, x ∈ A (a n) := by
    obtain ⟨d, hd, hda⟩ := SecondScott.lower_bound hl isOpen_interior hlk
      (fun n ↦ (a n).val) (fun n ↦ (a n).property.1)
    obtain ⟨x, hx, hxd⟩ := min_below hk (interior_subset hd)
    obtain ⟨j, -, hj⟩ := hda 0
    refine ⟨x, ⟨hx, hxd.trans (hj.trans (a j).property.2)⟩, frequently_atTop.mpr fun n ↦ ?_⟩
    obtain ⟨k, hk, hdk⟩ := hda n
    exact ⟨k, hk, hxd.trans hdk⟩
  obtain ⟨F, hf, hs, he⟩ := compact_finite_transversal
    ((compact_mins hk).inter_right isClosed_closure) hsmall A (fun _ ↦ isClosed_closure) hits
  exact ⟨F, hf, hs, fun _ h ↦ mem_saturation_iff.mpr (he ⟨_, h⟩)⟩

private theorem exceptions (hk : IsCompact K) (hl : IsCompact L) (hn : IsCompact N)
    (hlk : L ⊆ interior K) (hnl : N ⊆ interior L) (c : ℕ → X) (G : Set X)
    (hs : #↥(mins K \ G) < continuum) :
    ∃ E : Set X, E.Finite ∧ E ⊆ mins K ∩ pool c ∧
      N ∩ pool c ⊆ saturation ((mins K ∩ pool c ∩ G) ∪ E) := by
  have hw : WayBelowOpen N (interior L) := by
    refine ⟨hnl, fun B ho hcov ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hcov
    obtain ⟨F, hf, hfin, hsub⟩ := hn.elim_finite_subcover_image (c := id) ho (hnl.trans hcov)
    exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩
  let T := (N ∩ pool c) \ saturation (mins K ∩ pool c ∩ G)
  obtain ⟨S, hfin, hsub, hcov⟩ := CoherentScott.finiteLowerCovers (A := univ)
    (fun _ _ _ _ ↦ trivial) isOpen_interior hw T (fun _ h ↦ ⟨trivial, h.1.1⟩)
  have pool_sub (s : S) : down s.val ⊆ pool c := by
    obtain ⟨m, hm⟩ := (hsub s.property).1.2
    exact fun _ h ↦ ⟨m, (show SpecLE _ s.val from h).trans hm⟩
  have small (s : S) : #↥(mins K ∩ down s.val) < continuum := by
    refine (mk_le_mk_of_subset ?_).trans_lt hs
    rintro x ⟨hx, hxs⟩
    exact ⟨hx, fun hg ↦ (hsub s.property).2
      (mem_saturation_iff.mpr ⟨x, ⟨⟨hx, pool_sub s hxs⟩, hg⟩, hxs⟩)⟩
  choose F hf hfk hfl using fun s : S ↦ finite_slice hk hl hlk s.val (small s)
  have : Finite S := hfin
  refine ⟨⋃ s, F s, finite_iUnion hf, ?_, ?_⟩
  · intro x hx
    obtain ⟨s, h⟩ := mem_iUnion.mp hx
    exact ⟨(hfk s h).1, pool_sub s (hfk s h).2⟩
  intro y hy
  by_cases he : y ∈ saturation (mins K ∩ pool c ∩ G)
  · obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp he
    exact mem_saturation_iff.mpr ⟨x, Or.inl hx, hxy⟩
  obtain ⟨s, hs, d, hd, hdy, hds⟩ := hcov y ⟨hy, he⟩
  obtain ⟨a, ha, had⟩ := mem_saturation_iff.mp (hfl ⟨s, hs⟩ ⟨interior_subset hd.2, hds⟩)
  exact mem_saturation_iff.mpr ⟨a, Or.inr (mem_iUnion.mpr ⟨_, ha⟩), had.trans hdy⟩

omit [T0Space X] [ScottTopologySpace X] in
private theorem cut (A : Set X) (hk : IsCompact A) :
    ∃ C : ℕ → Set X, (∀ i, IsOpen (C i)) ∧ (Tests A →
      ∀ x ∈ A, ∀ U, IsOpen U → x ∈ U → ∃ i, x ∉ C i ∧ A \ C i ⊆ U) := by
  by_cases ht : Tests A
  case neg => exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun h ↦ (ht h).elim⟩
  obtain ⟨a, ha, he⟩ := ht
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ℕ)
  refine ⟨fun n ↦ ⋃ j ∈ f n, a j, fun _ ↦ isOpen_biUnion fun _ _ ↦ ha _, ?_⟩
  intro _ x hx U hu hxu
  have cover : A \ U ⊆ ⋃ i ∈ {i | x ∉ a i}, a i := by
    rintro y ⟨hy, hyu⟩
    by_contra hn
    have eq := he y hy x hx fun i hi ↦ by
      by_contra h
      exact hn (mem_iUnion₂.mpr ⟨i, h, hi⟩)
    exact hyu (eq.symm ▸ hxu)
  obtain ⟨s, hs, hfin, hcov⟩ := (hk.diff hu).elim_finite_subcover_image (fun _ _ ↦ ha _) cover
  obtain ⟨n, hn⟩ := hf hfin.toFinset
  refine ⟨n, ?_⟩
  simp only [hn, Set.Finite.mem_toFinset]
  constructor
  · intro h
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
    exact hs hj hj'
  rintro y ⟨hy, hy'⟩
  by_contra no
  exact hy' (hcov ⟨hy, no⟩)

variable [FirstCountableTopology X]

/-- The selected minimal points cover a later layer. Open tests detect
order from these points into later layers. Complements of a second
list of opens allow us to keep cluster points among the selected points. -/
theorem layer (K : ℕ → Set X) (hk : ∀ i, IsCompact (K i))
    (ht : ∀ i, K (i + 1) ⊆ interior (K i))
    {V : Set X} (hv : ∀ i, K i ⊆ V) (c : ℕ → X) (hc : ∀ m, ¬ Obstruction V (c m)) (i : ℕ) :
    ∃ (M : Set X) (b C D : ℕ → Set X),
      M ⊆ mins (K i) ∩ pool c ∧ K (i + 2) ∩ pool c ⊆ saturation M ∧
      (∀ n, IsOpen (b n)) ∧ (∀ n, IsOpen (C n)) ∧
      (∀ x ∈ M, ∀ j ≥ i, ∀ y ∈ mins (K j) ∩ pool c,
        (∀ n, x ∈ b n → y ∈ b n) → SpecLE x y) ∧
      (∀ z ∈ mins (K i), (∀ j, z ∈ D j) → z ∈ M) ∧
      ∀ x ∈ M, ∀ j, ∀ U, IsOpen U → x ∈ U →
        ∃ n, x ∉ C n ∧ mins (K i) \ C n ⊆ D j ∩ U := by
  have hanti : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  obtain ⟨a, u, ha, hu, hs, htst, hpair⟩ := prepare K hk hanti hv c hc i
  obtain ⟨E, he, he', hcov⟩ := exceptions (hk i) (hk (i + 1)) (hk (i + 2)) (ht i) (ht (i + 1))
    c (⋂ n, u n) hs
  have : Finite E := he
  let M := (mins (K i) ∩ pool c ∩ ⋂ n, u n) ∪ E
  let D (j) := (pool c ∩ u j) ∪ E
  obtain ⟨B, ho, hb, -, href⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := X)
  let bases (t : Option E) := match t with
    | none => a
    | some e => B e.val
  have hob (t n) : IsOpen (bases t n) := by
    cases t
    · exact ha _
    · exact ho _ _
  obtain ⟨b, hbo, hget⟩ := flatten bases hob
  choose H hH hh using fun m ↦ cut (mins (K i) ∩ down (c m))
    ((compact_mins (hk i)).inter_right isClosed_closure)
  let pieces (t : ℕ ⊕ E) (n : ℕ) := match t with
    | .inl m => (down (c m))ᶜ ∪ H m n
    | .inr e => (down e.val)ᶜ
  have hop (t n) : IsOpen (pieces t n) := by
    cases t
    · exact isClosed_closure.isOpen_compl.union (hH _ _)
    · exact isClosed_closure.isOpen_compl
  obtain ⟨C, hco, hchoose⟩ := flatten pieces hop
  refine ⟨M, b, C, D, union_subset inter_subset_left he', hcov, hbo, hco, ?_, ?_, ?_⟩
  · intro x hx j hj y hy hxy
    have seen (t n) : x ∈ bases t n → y ∈ bases t n := by
      obtain ⟨l, hl⟩ := hget t n
      rw [← hl]
      exact hxy l
    rcases hx with hx | hx
    · exact hpair x hx.1.1 (mem_iInter.mp hx.2) j hj y hy (seen none)
    refine specLE_iff_forall_isOpen.mpr fun U hu hxU ↦ ?_
    obtain ⟨k, hk⟩ := href x _ (hu.mem_nhds hxU)
    exact hk (seen (some ⟨x,hx⟩) k (hb _ _))
  · intro z hz h
    by_cases hez : z ∈ E
    · exact Or.inr hez
    exact Or.inl ⟨⟨hz, ((h 0).resolve_right hez).1⟩,
      mem_iInter.mpr fun j ↦ ((h j).resolve_right hez).2⟩
  rintro x (⟨⟨hx, m, hm⟩, hg⟩ | hx) j U ho hxu
  · obtain ⟨n, hn, hs⟩ := hh m (htst x hx (mem_iInter.mp hg) m hm) x ⟨hx, hm⟩ _
      (ho.inter (hu j)) ⟨hxu, mem_iInter.mp hg j⟩
    obtain ⟨l, hl⟩ := hchoose (.inl m) n
    refine ⟨l, ?_⟩
    rw [hl]
    refine ⟨fun h ↦ hn (h.resolve_left (fun h ↦ h hm)), ?_⟩
    rintro z ⟨hz, hz'⟩
    have hzm : SpecLE z (c m) := by by_contra h; exact hz' (Or.inl h)
    have hzU := hs ⟨⟨hz, hzm⟩, fun h ↦ hz' (Or.inr h)⟩
    exact ⟨Or.inl ⟨⟨m, hzm⟩, hzU.2⟩, hzU.1⟩
  obtain ⟨n, hn⟩ := hchoose (.inr ⟨x,hx⟩) 0
  refine ⟨n, ?_⟩
  rw [hn]
  refine ⟨fun h ↦ h (specLE_refl _), ?_⟩
  rintro z ⟨hz, hz'⟩
  have hzx : SpecLE z x := by by_contra h; exact hz' h
  rw [(he' hx).1.2 z hz.1 hzx]
  exact ⟨Or.inr hx, hxu⟩

end TopologyByExample.OpenProblems.Scott6120.Antichains
