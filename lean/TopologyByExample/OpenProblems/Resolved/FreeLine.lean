/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.OpenUniversalCH
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.OpenProblems.Resolved.FreeCones

/-!
# A Souslin line which is hereditarily paracompact off the diagonal

Assume the diamond principle. The maximal branches of a free Souslin tree of functions into the
integers, ordered lexicographically, form a Souslin line in which the cones of nodes are a base.
The complement of the diagonal in the square splits into open pieces according to the level at
which the two branches separate, and each piece is hereditarily Lindelöf because the tree is free.
Hence every subspace of the complement of the diagonal is a topological sum of regular Lindelöf
spaces, and is paracompact. The question whether there can be such a Souslin line is due to
H. R. Bennett and D. J. Lutzer.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Order Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The maximal branches of a tree of functions, ordered lexicographically. -/
def Line (f : Ω₁ → Row) : Type := {x : Lex (Ω₁ → ℤ) // IsBranch f (ofLex x)}

noncomputable instance (f : Ω₁ → Row) : LinearOrder (Line f) :=
  inferInstanceAs (LinearOrder {x : Lex (Ω₁ → ℤ) // IsBranch f (ofLex x)})

noncomputable instance (f : Ω₁ → Row) : TopologicalSpace (Line f) := Preorder.topology _

instance (f : Ω₁ → Row) : OrderTopology (Line f) := ⟨rfl⟩

variable {f : Ω₁ → Row}

/-- The function of a branch. -/
def Line.fn (x : Line f) : Ω₁ → ℤ := ofLex x.val

theorem Line.isBranch (x : Line f) : IsBranch f x.fn := x.property

theorem Line.ext {x y : Line f} (h : x.fn = y.fn) : x = y := Subtype.ext h

theorem lt_iff_of_agree {x y : Line f} {γ : Ω₁} (h : Agree γ x.fn y.fn)
    (hne : x.fn γ ≠ y.fn γ) : x < y ↔ x.fn γ < y.fn γ := by
  constructor
  · rintro ⟨δ, h1, h2⟩
    have h1 : Agree δ x.fn y.fn := h1
    have h2 : x.fn δ < y.fn δ := h2
    obtain h3 | rfl | h3 := lt_trichotomy δ γ
    · exact absurd (h δ h3) h2.ne
    · exact h2
    · exact absurd (h1 γ h3) hne
  · exact fun h2 => ⟨γ, h, h2⟩

theorem exists_agree {x y : Line f} (h : x ≠ y) :
    ∃ δ, Agree δ x.fn y.fn ∧ x.fn δ ≠ y.fn δ ∧ InTree f δ x.fn :=
  exists_split x.isBranch y.isBranch fun h' => h (Line.ext h')

/-- The branches which agree with a given one below a level. -/
def Cone (ξ : Ω₁) (x : Line f) : Set (Line f) := {y | Agree ξ x.fn y.fn}

theorem exists_line (hf : Free f) (u : Node) : ∃ x : Line f, On f u x.fn := by
  obtain ⟨x, hx, hu⟩ := hf.exists_isBranch u
  exact ⟨⟨toLex x, hx⟩, hu⟩

theorem exists_next (hf : Free f) {x : Line f} {ξ : Ω₁} (h : InTree f ξ x.fn) (k : ℤ) :
    ∃ y : Line f, Agree ξ y.fn x.fn ∧ y.fn ξ = k := by
  obtain ⟨m, hm⟩ := h
  obtain ⟨α, n, h1, h2, h3⟩ := hf.split ξ m k
  obtain ⟨y, hy⟩ := exists_line hf (α, n)
  exact ⟨y, fun γ hγ => (hy γ (hγ.trans h1)).trans ((h2 γ hγ).trans (hm γ hγ).symm),
    (hy ξ h1).trans h3⟩

theorem exists_around (hf : Free f) {x : Line f} {ξ : Ω₁} (h : InTree f ξ x.fn) :
    ∃ y z : Line f, (y < x ∧ x < z) ∧ Ioo y z ⊆ Cone ξ x := by
  obtain ⟨y, hy, hy'⟩ := exists_next hf h (x.fn ξ - 1)
  obtain ⟨z, hz, hz'⟩ := exists_next hf h (x.fn ξ + 1)
  refine ⟨y, z, ⟨(lt_iff_of_agree hy (by lia)).mpr (by lia),
    (lt_iff_of_agree hz.symm (by lia)).mpr (by lia)⟩, fun w hw => ?_⟩
  by_contra hn
  obtain ⟨δ, h1, h2, -⟩ := exists_agree (x := x) (y := w) fun h' => hn (h' ▸ fun _ _ => rfl)
  have h3 : δ < ξ := not_le.mp fun h' => hn (h1.mono h')
  have h4 := hy δ h3
  have h5 := hz δ h3
  have h6 := (lt_iff_of_agree ((hy.mono h3.le).trans h1) (by rwa [h4])).mp hw.1
  have h7 := (lt_iff_of_agree (h1.symm.trans (hz.mono h3.le).symm)
    (by rw [h5]; exact h2.symm)).mp hw.2
  lia

theorem cone_mem_nhds (hf : Free f) {x : Line f} {ξ : Ω₁} (h : InTree f ξ x.fn) :
    Cone ξ x ∈ 𝓝 x := by
  obtain ⟨y, z, h1, h2⟩ := exists_around hf h
  exact Filter.mem_of_superset (Ioo_mem_nhds h1.1 h1.2) h2

theorem inTree_zero (x : Line f) : ∃ ξ, InTree f ξ x.fn := by
  obtain ⟨b, -, hb⟩ := (wellFounded_lt (α := Ω₁)).has_min univ univ_nonempty
  exact ⟨b, 0, fun γ hγ => (hb γ (mem_univ _) hγ).elim⟩

theorem exists_cone (hf : Free f) {x : Line f} {O : Set (Line f)} (hO : O ∈ 𝓝 x) :
    ∃ ξ, InTree f ξ x.fn ∧ Cone ξ x ⊆ O := by
  have h1 : NoMinOrder (Line f) := ⟨fun x => by
    obtain ⟨ξ, hξ⟩ := inTree_zero x
    obtain ⟨y, z, h, -⟩ := exists_around hf hξ
    exact ⟨y, h.1⟩⟩
  have h2 : NoMaxOrder (Line f) := ⟨fun x => by
    obtain ⟨ξ, hξ⟩ := inTree_zero x
    obtain ⟨y, z, h, -⟩ := exists_around hf hξ
    exact ⟨z, h.2⟩⟩
  obtain ⟨y, z, ⟨hy, hz⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hO
  obtain ⟨δ, h3, h4, h5⟩ := exists_agree hy.ne'
  obtain ⟨ε, h6, h7, h8⟩ := exists_agree hz.ne
  obtain ⟨δ', h9, h10⟩ := hf.exists_gt h5
  obtain ⟨ε', h11, h12⟩ := hf.exists_gt h8
  have hin : InTree f (max δ' ε') x.fn := by
    rcases max_choice δ' ε' with h | h
    · rwa [h]
    · rwa [h]
  refine ⟨max δ' ε', hin, fun w hw => hs ⟨?_, ?_⟩⟩
  · have hw' : Agree δ' x.fn w.fn := Agree.mono hw (le_max_left _ _)
    have h13 := hw' δ h9
    refine (lt_iff_of_agree (h3.symm.trans (hw'.mono h9.le)) (by rw [← h13]; exact h4.symm)).mpr ?_
    rw [← h13]
    exact (lt_iff_of_agree h3.symm h4.symm).mp hy
  · have hw' : Agree ε' x.fn w.fn := Agree.mono hw (le_max_right _ _)
    have h13 := hw' ε h11
    refine (lt_iff_of_agree ((hw'.mono h11.le).symm.trans h6) (by rwa [← h13])).mpr ?_
    rw [← h13]
    exact (lt_iff_of_agree h6 h7).mp hz

theorem not_separable (hf : Free f) : ¬ SeparableSpace (Line f) := by
  rintro ⟨D, hD, hd⟩
  choose l hl using fun x : Line f => hf.exists_not_inTree x.fn
  obtain ⟨α, hα⟩ := OrdinalCombinatorics.exists_bound_of_countable (hD.image l)
  obtain ⟨z, hz⟩ := exists_line hf (α, 0)
  have h1 : InTree f α z.fn := hz.inTree
  obtain ⟨y, hyD, hy⟩ := hd.inter_nhds_nonempty (cone_mem_nhds hf h1)
  exact hl y (hf.mono (h1.congr hy) (hα (mem_image_of_mem l hyD)).le)

theorem hereditarilyLindelof (hf : Free f) : HereditarilyLindelofSpace (Line f) := by
  refine ⟨fun S _ => isLindelof_of_countable_subcover fun {ι} U hU hS => ?_⟩
  obtain ⟨𝒲, h1, h2, h3⟩ := hf.exists_countable_one
    {b | ∃ i, ∀ y : Line f, On f b y.fn → y ∈ U i}
  obtain rfl | ⟨s, hs⟩ := S.eq_empty_or_nonempty
  · exact ⟨∅, countable_empty, empty_subset _⟩
  have : Nonempty ι := (mem_iUnion.mp (hS hs)).nonempty
  choose! i hi using h1
  refine ⟨i '' 𝒲, h2.image i, fun x hx => ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hS hx)
  obtain ⟨ξ, ⟨m, hm⟩, h4⟩ := exists_cone hf ((hU j).mem_nhds hj)
  obtain ⟨b, hb, hbx⟩ := h3 x.fn (ξ, m) ⟨j, fun y hy => h4 (hm.trans hy.symm)⟩ hm
  exact mem_biUnion (mem_image_of_mem i hb) (hi hb x hbx)

theorem isLindelof_pairs (hf : Free f) (β : Ω₁) {S : Set (Line f × Line f)}
    (hβ : ∀ p ∈ S, ¬ Agree β p.1.fn p.2.fn) : IsLindelof S := by
  refine isLindelof_of_countable_subcover fun {ι} U hU hS => ?_
  obtain ⟨𝒲, h1, h2, h3⟩ := hf.exists_countable_two
    {b | ∃ i, ∀ x y : Line f, On f b.1 x.fn → On f b.2 y.fn → (x, y) ∈ U i} β
  obtain rfl | ⟨s, hs⟩ := S.eq_empty_or_nonempty
  · exact ⟨∅, countable_empty, empty_subset _⟩
  have : Nonempty ι := (mem_iUnion.mp (hS hs)).nonempty
  choose! i hi using h1
  refine ⟨i '' 𝒲, h2.image i, fun ⟨x, y⟩ hx => ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hS hx)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp ((hU j).mem_nhds hj)
  obtain ⟨ξ, ⟨m, hm⟩, h4⟩ := exists_cone hf hA
  obtain ⟨η, ⟨n, hn⟩, h5⟩ := exists_cone hf hB
  obtain ⟨b, hb, hbx, hby⟩ := h3 x.fn y.fn (hβ _ hx) ((ξ, m), (η, n))
    ⟨j, fun x' y' hx' hy' => hAB ⟨h4 (hm.trans hx'.symm), h5 (hn.trans hy'.symm)⟩⟩ hm hn
  exact mem_biUnion (mem_image_of_mem i hb) (hi hb x y hbx hby)

theorem paracompact_offDiagonal (hf : Free f)
    (Y : Set {p : Line f × Line f // p.1 ≠ p.2}) :
    ParacompactSpace Y := by
  choose δ h1 h2 h3 using fun p : Y => exists_agree p.val.property
  have hval : IsInducing (Subtype.val ∘ Subtype.val : Y → Line f × Line f) :=
    IsInducing.comp ⟨rfl⟩ ⟨rfl⟩
  have hloc : IsLocallyConstant δ := by
    refine (IsLocallyConstant.iff_eventually_eq δ).mpr fun p => ?_
    obtain ⟨α, hα, h4⟩ := hf.exists_gt (h3 p)
    obtain ⟨β, hβ, h5⟩ := hf.exists_gt ((h3 p).congr (h1 p))
    have h6 := (hval.continuous.tendsto p).eventually
      (prod_mem_nhds (cone_mem_nhds hf h4) (cone_mem_nhds hf h5))
    filter_upwards [h6] with q hq
    have h7 : Agree α p.val.val.1.fn q.val.val.1.fn := hq.1
    have h8 : Agree β p.val.val.2.fn q.val.val.2.fn := hq.2
    have h9 : Agree (δ p) q.val.val.1.fn q.val.val.2.fn :=
      (h7.mono hα.le).symm.trans ((h1 p).trans (h8.mono hβ.le))
    have h10 : q.val.val.1.fn (δ p) ≠ q.val.val.2.fn (δ p) := by
      rw [← h7 _ hα, ← h8 _ hβ]
      exact h2 p
    exact le_antisymm (not_lt.mp fun h => h10 (h1 q _ h)) (not_lt.mp fun h => h2 q (h9 _ h))
  refine CompactHausdorff.paracompactSpace_of_clopen_lindelof_partition
    (P := fun d => δ ⁻¹' {d}) (fun d => hloc.isClopen_fiber d) ?_ ?_ fun d => ?_
  · exact fun d e h => disjoint_left.mpr fun p hd he => h (hd.symm.trans he)
  · exact eq_univ_of_forall fun p => mem_iUnion.mpr ⟨δ p, rfl⟩
  · obtain ⟨β, hβ⟩ := exists_gt d
    rw [hval.isLindelof_iff]
    refine isLindelof_pairs hf β ?_
    rintro _ ⟨p, rfl, rfl⟩ h
    exact h2 p (h _ hβ)

/-- The diamond principle gives a Souslin line whose square is hereditarily paracompact off the
diagonal. -/
public theorem op4316 (h : OrdinalCombinatorics.Diamond) :
    Opit2Ch01To17.BennettLutzerSouslinLineHparOffDiagonal := by
  obtain ⟨f, hf⟩ := exists_free h
  have := hereditarilyLindelof hf
  exact ⟨Line f, inferInstance, ⟨⟨inferInstance, inferInstance⟩,
    OpenUniversals.topCellularity_le _, not_separable hf⟩, paracompact_offDiagonal hf⟩

end TopologyByExample.OpenProblems.Resolved.FreeTree
