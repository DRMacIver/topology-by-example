/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.CommonPoints
public import TopologyByExample.Forcing.PnRows.Blocks
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.TreePoset.Params

/-!
# The poset of finite families of incomparable blocks

Let `g` describe finite blocks of countable ordinals with indices in `I`, and let `R` be a tree
order. The conditions of the poset are the finite subsets `s` of `I` such that no element of a block
in `s` is below an element of another block in `s`. Suppose that `R` has no uncountable chain in the
union of the blocks. Let `K` be a countable elementary submodel, and let `(s, o)` be a pair in a set
`D ∈ K`, where the object `o` passes through a sequence at the height of `K`. Then there is a
pair `(s', o') ∈ D` such that `s' ∈ K` is compatible with `s` and `o'` approximates this sequence.

* `exists_amalgam`: this property.
* `exists_settles`: the poset keeps the systems of sequences of nodes.
* `hasCCC_familyPoset`: the poset is ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski Approximation PPointLimit
open TopologyByExample.Forcing.CompactLSpaces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R I g S b s t k l x y : ZFSet.{u}} {m : ℕ}

/-- An element of the block `k` is below an element of the block `l`. -/
@[expose] def Link (V : Set ZFSet.{u}) [TransitiveModel V] (R g k l : ZFSet.{u}) : Prop :=
  ∃ x ∈ aleph1In V, ∃ y ∈ aleph1In V, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    Tr g k x i ∧ Tr g l y j ∧ ZFSet.pair x y ∈ R

theorem definable_link (hR : R ∈ V) (hg : g ∈ V) : Definable2 V (Link V R g) := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  unfold Link Tr
  zfdef

/-- The finite sets of indices of incomparable blocks. -/
@[expose] noncomputable def familyConditions (V : Set ZFSet.{u}) [TransitiveModel V]
    (R I g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ s ⊆ I ∧ ∀ k ∈ s, ∀ l ∈ s, k ≠ l → ¬ Link V R g k l) (finSets V)

theorem mem_familyConditions : s ∈ familyConditions V R I g ↔ (s ⊆ aleph1In V ∧
    {x | x ∈ s}.Finite) ∧ s ⊆ I ∧ ∀ k ∈ s, ∀ l ∈ s, k ≠ l → ¬ Link V R g k l :=
  ZFSet.mem_sep.trans (and_congr_left' mem_finSets)

theorem familyConditions_mem (hR : R ∈ V) (hI : I ∈ V) (hg : g ∈ V) :
    familyConditions V R I g ∈ V := by
  have h := definable_link hR hg
  refine sep_mem_of_definable ?_ finSets_mem
  refine DefinablePred.of_iff (P := fun ρ ↦ (∀ k ∈ ρ 0, k ∈ I) ∧ ∀ k ∈ ρ 0, ∀ l ∈ ρ 0, k ≠ l →
    ¬ Link V R g k l) (by zfdef [h]) fun _ _ ↦ Iff.rfl

private theorem pair_mem_reverse {P : ZFSet.{u}} :
    ZFSet.pair s t ∈ ZFSet.pairSep (fun p q ↦ q ⊆ p) P P ↔ s ∈ P ∧ t ∈ P ∧ t ⊆ s := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨s, h, t, h', rfl, h''⟩⟩
  rintro ⟨_, h, _, h', he, h''⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h, h', h''⟩

private theorem empty_mem_family : ∅ ∈ familyConditions V R I g :=
  mem_familyConditions.mpr ⟨⟨ZFSet.empty_subset _, Set.finite_empty.subset fun x hx ↦
    (ZFSet.notMem_empty x hx).elim⟩, ZFSet.empty_subset _, fun k hk ↦
      (ZFSet.notMem_empty k hk).elim⟩

/-- The poset of finite families of incomparable blocks, ordered by reverse inclusion. -/
noncomputable def familyPoset (V : Set ZFSet.{u}) [TransitiveModel V] {R I g : ZFSet.{u}}
    (hR : R ∈ V) (hI : I ∈ V) (hg : g ∈ V) : ForcingPoset V where
  P := familyConditions V R I g
  le := ZFSet.pairSep (fun p q ↦ q ⊆ p) (familyConditions V R I g) (familyConditions V R I g)
  one := ∅
  P_mem := familyConditions_mem hR hI hg
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (familyConditions_mem hR hI hg) (familyConditions_mem hR hI hg)
  one_mem := empty_mem V
  one_mem_P := empty_mem_family
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_reverse.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h⟩ := pair_mem_reverse.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_reverse.mp h'
    exact pair_mem_reverse.mpr ⟨hp, hr, fun _ hx ↦ h (h' hx)⟩
  le_one p hp := pair_mem_reverse.mpr ⟨hp, empty_mem_family, ZFSet.empty_subset _⟩

variable {hR : R ∈ V} {hI : I ∈ V} {hg : g ∈ V}

theorem mem_familyPoset : s ∈ (familyPoset V hR hI hg).P ↔ (s ⊆ aleph1In V ∧
    {x | x ∈ s}.Finite) ∧ s ⊆ I ∧ ∀ k ∈ s, ∀ l ∈ s, k ≠ l → ¬ Link V R g k l :=
  mem_familyConditions

theorem familyPoset_le_iff : (familyPoset V hR hI hg).Le s t ↔
    s ∈ (familyPoset V hR hI hg).P ∧ t ∈ (familyPoset V hR hI hg).P ∧ t ⊆ s := pair_mem_reverse

/-- Two conditions are compatible if there are no relations between their blocks. -/
theorem familyPoset_compat_iff (hs : s ∈ (familyPoset V hR hI hg).P)
    (ht : t ∈ (familyPoset V hR hI hg).P) : (familyPoset V hR hI hg).Compat s t ↔
      ∀ k ∈ s, ∀ l ∈ t, k ≠ l → ¬ Link V R g k l ∧ ¬ Link V R g l k := by
  constructor
  · rintro ⟨r, hr, h1, h2⟩ k hk l hl hkl
    have h := (mem_familyPoset.mp hr).2.2
    have hk := (familyPoset_le_iff.mp h1).2.2 hk
    have hl := (familyPoset_le_iff.mp h2).2.2 hl
    exact ⟨h k hk l hl hkl, h l hl k hk hkl.symm⟩
  · intro h
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_familyPoset.mp hs
    obtain ⟨⟨h1', h2'⟩, h3', h4'⟩ := mem_familyPoset.mp ht
    have hu : s ∪ t ∈ (familyPoset V hR hI hg).P := mem_familyPoset.mpr ⟨⟨fun x hx ↦
      (ZFSet.mem_union.mp hx).elim (h1 ·) (h1' ·), (h2.union h2').subset fun x hx ↦
        ZFSet.mem_union.mp hx⟩, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h3 ·) (h3' ·),
          fun k hk l hl hkl ↦ ?_⟩
    · exact ⟨_, hu, familyPoset_le_iff.mpr ⟨hu, hs, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
        familyPoset_le_iff.mpr ⟨hu, ht, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
    · rcases ZFSet.mem_union.mp hk with hk | hk <;> rcases ZFSet.mem_union.mp hl with hl | hl
      exacts [h4 k hk l hl hkl, (h k hk l hl hkl).1, (h l hl k hk hkl.symm).2, h4' k hk l hl hkl]

/-! ### The tree of all elements of blocks -/

/-- The union of the blocks. -/
@[expose] noncomputable def blockSet (V : Set ZFSet.{u}) [TransitiveModel V] (I g : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ k ∈ I, ∃ n ∈ ZFSet.omega, Tr g k x n) (aleph1In V)

/-- The reflexive form of the order on the union of the blocks. -/
@[expose] noncomputable def blockOrder (V : Set ZFSet.{u}) [TransitiveModel V] (R I g : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ x = y ∨ ZFSet.pair x y ∈ R) (blockSet V I g) (blockSet V I g)

theorem mem_blockOrder : ZFSet.pair x y ∈ blockOrder V R I g ↔ x ∈ blockSet V I g ∧
    y ∈ blockSet V I g ∧ (x = y ∨ ZFSet.pair x y ∈ R) := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨x, h, y, h', rfl, h''⟩⟩
  rintro ⟨_, h, _, h', he, h''⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h, h', h''⟩

theorem blockSet_mem (hI : I ∈ V) (hg : g ∈ V) : blockSet V I g ∈ V := by
  have hw := omega_mem (M := V)
  exact sep_mem_of_definable (by unfold Tr; zfdef) aleph1In_mem

/-- The blocks form a tree without uncountable chains. -/
theorem isThinTree_blocks (hT : IsTreeOrder V R) (hR : R ∈ V) (hI : I ∈ V) (hg : g ∈ V)
    (hc : ∀ C ∈ V, C ⊆ blockSet V I g → (∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ R) →
      ¬ IsCofinalAleph1In V C) : IsThinTree V (blockSet V I g) (blockOrder V R I g) := by
  have hTm := blockSet_mem hI hg
  have ho := isOrdinal_aleph1In (M := V)
  have hTO {x} (hx : x ∈ blockSet V I g) : x ∈ aleph1In V := (ZFSet.mem_sep.mp hx).1
  have hOm : blockOrder V R I g ∈ V := pairSep_mem (by zfdef) hTm hTm
  refine ⟨hTm, hOm, fun x hx ↦ mem_blockOrder.mpr ⟨hx, hx, .inl rfl⟩, fun x hx y hy z hz h h' ↦ ?_,
    fun x hx y hy z hz h h' ↦ ?_, fun y hy ↦ ?_, fun C hC hCT h ↦ ?_⟩
  · rcases (mem_blockOrder.mp h).2.2 with rfl | h1
    · exact h'
    rcases (mem_blockOrder.mp h').2.2 with rfl | h2
    exacts [h, mem_blockOrder.mpr ⟨hx, hz, .inr (hT.trans x y z h1 h2)⟩]
  · rcases (mem_blockOrder.mp h).2.2 with rfl | h1
    · exact .inr h'
    rcases (mem_blockOrder.mp h').2.2 with rfl | h2
    · exact .inl h
    rcases (ho.mem (hTO hx)).mem_trichotomous (ho.mem (hTO hy)) with h | h | h
    exacts [.inl (mem_blockOrder.mpr ⟨hx, hy, .inr (hT.pred x y z h1 h2 h)⟩),
      .inl (mem_blockOrder.mpr ⟨hx, hy, .inl h⟩),
      .inr (mem_blockOrder.mpr ⟨hy, hx, .inr (hT.pred y x z h2 h1 h)⟩)]
  · have hyV := trans hTm hy
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hTm) (insert_mem hyV hyV)
      (fun x hx ↦ ?_) (isCountableIn_insert hyV hyV (isCountableIn_of_mem_aleph1In (hTO hy)))
    rcases (mem_blockOrder.mp (ZFSet.mem_sep.mp hx).2).2.2 with rfl | h
    exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (hT.lt _ _ h).1]
  · by_contra hu
    refine hc C hC hCT (fun x hx y hy hxy ↦ ?_)
      (isCofinal_of_uncountable hC (fun x hx ↦ hTO (hCT hx)) hu)
    rcases h x hx y hy with h | h <;> rcases (mem_blockOrder.mp h).2.2 with h | h
    exacts [(ZFSet.mem_irrefl x (by rwa [← h] at hxy)).elim, h,
      (ZFSet.mem_irrefl x (by rwa [h] at hxy)).elim, (ZFSet.mem_asymm hxy (hT.lt _ _ h).1).elim]

/-! ### Amalgamation -/

private theorem link_iff : Link V R g k l ↔ ∃ x y i j, x ∈ aleph1In V ∧ y ∈ aleph1In V ∧
    i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧ Tr g k x i ∧ Tr g l y j ∧ ZFSet.pair x y ∈ R :=
  ⟨fun ⟨x, hx, y, hy, i, hi, j, hj, h⟩ ↦ ⟨x, y, i, j, hx, hy, hi, hj, h⟩,
    fun ⟨x, y, i, j, hx, hy, hi, hj, h⟩ ↦ ⟨x, hx, y, hy, i, hi, j, hj, h⟩⟩

/-- **Amalgamation.** A condition which is paired with an object through a sequence at the height of
a submodel is compatible with a condition in the submodel which is paired with an object
approximating the sequence. -/
theorem exists_amalgam (h : IsBlocks V I g m)
    (hD : IsCopyData V S (blockSet V I g) (blockOrder V R I g)) (hb : b ∈ aleph1In V) :
    ∃ L : List ZFSet.{u}, (∀ x ∈ L, x ∈ V) ∧ ∀ θ K, Model V θ K → (∀ x ∈ L, x ∈ K) →
      ∀ D ∈ K, ∀ s ∈ (familyPoset V hR hI hg).P, ∀ o ∈ objects V S b, ZFSet.pair s o ∈ D →
        ∀ t, Tr (rights V S b) o (Model.height V K) t → ∃ s' ∈ (familyPoset V hR hI hg).P,
          s' ∈ K ∧ ∃ o' ∈ objects V S b, ZFSet.pair s' o' ∈ D ∧
            Tr (lefts V S b) o' (Model.height V K) t ∧ (familyPoset V hR hI hg).Compat s s' := by
  have hO := objects_mem hD.nodes.mem (trans aleph1In_mem hb)
  have hP := (familyPoset V hR hI hg).P_mem
  let P := (familyPoset V hR hI hg).P
  let T := blockSet V I g
  have hT : T ∈ V := blockSet_mem hI hg
  obtain ⟨L, hL, hcop⟩ := hD.exists_copies hb
  refine ⟨P :: T :: I :: g :: objects V S b :: L, by
    simp only [List.mem_cons, forall_eq_or_imp]
    exact ⟨hP, hT, hI, hg, hO, hL⟩, fun θ K hK hKl D hDK s hs o ho hso t hoR ↦ ?_⟩
  simp only [List.mem_cons, forall_eq_or_imp] at hKl
  obtain ⟨hPK, hTK, hIK, hgK, hOK, hLK⟩ := hKl
  have hwK := hK.omega_mem hTK
  obtain ⟨⟨hsO, hsf⟩, hsI, hsl⟩ := mem_familyPoset.mp hs
  have hsV := trans hP hs
  have hKV := hK.elem.1
  -- the part of the condition in the submodel
  let s₀ := ZFSet.sep (· ∈ K) s
  have hs₀ : s₀ ∈ K := hK.finite_mem hTK (hsf.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1)
    fun _ h ↦ (ZFSet.mem_sep.mp h).2
  -- the set `ρ` contains the blocks of `s` outside this part
  let New (s ρ : ZFSet.{u}) : Prop := ∀ k ∈ s, k ∈ s₀ ∨ ∀ x ∈ T, ∀ n ∈ ZFSet.omega,
    Tr g k x n → x ∈ ρ
  let Fin := b3FinSubsetsIn V T
  have hFin : Fin ∈ K := TreePoset.model_finSubsets_mem hK hTK
  have hFinP : Fin ⊆ powersetIn V T := fun a ha ↦ by
    obtain ⟨haV, haT, -⟩ := (mem_b3FinSubsetsIn hT).mp ha
    exact (mem_powersetIn hT).mpr ⟨haV, haT⟩
  let F := ZFSet.sep (fun z ↦ ∃ s ∈ P, s₀ ⊆ s ∧ ∃ o ∈ objects V S b, ∃ ρ ∈ Fin,
    z = ZFSet.pair o ρ ∧ ZFSet.pair s o ∈ D ∧ New s ρ) (ZFSet.prod (objects V S b) Fin)
  have hF : F ∈ K := hK.sep (TreePoset.model_prod_mem hK hOK hFin) (.bex 1
    ((PureDelta0.subset 3 0).and (.bex 4 (.bex 6 ((PureDelta0.isPair 1 0 3).and
      ((PureDelta0.pair_mem 2 1 8).and (.ball 2 ((PureDelta0.mem 0 6).or (.ball 10 (.ball 12
        ((delta0_tr 14 2 1 0).imp (PureDelta0.mem 1 3))))))))))))
    [P, s₀, objects V S b, Fin, D, T, ZFSet.omega, g] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hPK, hs₀, hOK, hFin, hDK, hTK, hwK, hgK]) fun _ _ ↦ Iff.rfl
  have hFm {o ρ : ZFSet.{u}} (hz : ZFSet.pair o ρ ∈ F) : o ∈ objects V S b ∧ ρ ∈ Fin ∧
      ∃ s ∈ P, s₀ ⊆ s ∧ ZFSet.pair s o ∈ D ∧ New s ρ := by
    obtain ⟨-, s, hs, hrs, o', ho', ρ', hρ', he, h1, h2⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ho', hρ', s, hs, hrs, h1, h2⟩
  let ρ := ZFSet.sep (fun x ↦ ∃ k ∈ s, k ∉ K ∧ ∃ n ∈ ZFSet.omega, Tr g k x n) T
  have hw := omega_mem (M := V)
  have hρV : ρ ∈ V := sep_mem_of_definable (by unfold Tr; zfdef) hT
  have hρf : {x | x ∈ ρ}.Finite := by
    refine (hsf.biUnion fun k hk ↦ (h.finite k (hsI hk)).image fun z ↦
      Classical.epsilon fun x ↦ ∃ n, z = ZFSet.pair x n).subset fun x hx ↦ ?_
    obtain ⟨-, k, hk, -, n, -, hn⟩ := ZFSet.mem_sep.mp hx
    refine Set.mem_iUnion₂.mpr ⟨k, hk, _, hn, ?_⟩
    obtain ⟨n', hn'⟩ := Classical.epsilon_spec
      (p := fun x' ↦ ∃ n', ZFSet.pair x n = ZFSet.pair x' n') ⟨x, n, rfl⟩
    exact (ZFSet.pair_inj.mp hn').1.symm
  have hρF : ρ ∈ Fin := (mem_b3FinSubsetsIn hT).mpr
    ⟨hρV, ZFSet.sep_subset, CohenSymmetry.finite_in hρV hρf⟩
  have hρm {k x n} (hk : k ∈ s) (hk' : k ∉ s₀) (hx : x ∈ T) (hn : n ∈ ZFSet.omega)
      (h : Tr g k x n) : x ∈ ρ := ZFSet.mem_sep.mpr ⟨hx, k, hk, fun h' ↦
    hk' (ZFSet.mem_sep.mpr ⟨hk, h'⟩), n, hn, h⟩
  have hoF : ZFSet.pair o ρ ∈ F := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ho, hρF⟩, s, hs,
    fun _ h ↦ (ZFSet.mem_sep.mp h).1, o, ho, ρ, hρF, rfl, hso, fun k hk ↦
      or_iff_not_imp_left.mpr fun h' x hx n hn hxn ↦ hρm hk h' hx hn hxn⟩
  obtain ⟨o', ρ', hcF, -, hfree⟩ := hcop θ K hK hLK F hF (fun z hz ↦ by
      obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hFinP hc⟩)
    (fun o ρ hz ↦ CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hT).mp (hFm hz).2.1).2.2) o ρ hoF
    (fun x hx hxK ↦ by
      obtain ⟨-, k, hk, hkK, n, hn, hxn⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨k', hk'K, hk'I, n', -, hxn'⟩ := hK.witness hIK
        (P := fun k ↦ ∃ n ∈ ZFSet.omega, Tr g k x n) (.bex 1 (delta0_tr 4 1 3 0))
          [ZFSet.omega, x, g] (by simp [hwK, hxK, hgK]) (fun _ _ ↦ Iff.rfl) ⟨k, hsI hk, n, hn, hxn⟩
      have ho := isOrdinal_aleph1In (M := V)
      rcases (ho.mem (hsO hk)).mem_trichotomous (ho.mem (h.sub hk'I)) with h' | h' | h'
      · exact ZFSet.mem_irrefl x (h.order k (hsI hk) k' hk'I h' x x _ _ hxn hxn')
      · exact hkK (h' ▸ hk'K)
      · exact ZFSet.mem_irrefl x (h.order k' hk'I k (hsI hk) h' x x _ _ hxn' hxn)) t hoR
          (hρf.toFinset.card + 1)
  obtain ⟨j, hj⟩ := hfree (by
    rw [hρf.encard_eq_coe_toFinset_card]
    exact_mod_cast Nat.lt_succ_self _)
  obtain ⟨hjF, hjK, hjL⟩ := hcF j
  obtain ⟨ho', -, hex⟩ := hFm hjF
  obtain ⟨hoK, hρK⟩ := hK.unpair hjK
  obtain ⟨s', hs'K, hs', hs's, hs'D, hs'N⟩ := hK.witness hPK
    (P := fun s ↦ s₀ ⊆ s ∧ ZFSet.pair s (o' j) ∈ D ∧ New s (ρ' j))
    ((PureDelta0.subset 1 0).and ((PureDelta0.pair_mem 0 2 3).and (.ball 0
      ((PureDelta0.mem 0 2).or (.ball 6 (.ball 8 ((delta0_tr 10 2 1 0).imp
        (PureDelta0.mem 1 7)))))))) [s₀, o' j, D, ρ' j, T, ZFSet.omega, g]
    (by simp [hs₀, hoK, hDK, hρK, hTK, hwK, hgK]) (fun _ _ ↦ Iff.rfl) hex
  refine ⟨s', hs', hs'K, o' j, ho', hs'D, hjL, (familyPoset_compat_iff hs hs').mpr
    fun k hk l hl hkl ↦ ?_⟩
  obtain ⟨⟨hs'O, -⟩, hs'I, hs'l⟩ := mem_familyPoset.mp hs'
  by_cases hk₀ : k ∈ s₀
  · exact ⟨hs'l k (hs's hk₀) l hl hkl, hs'l l hl k (hs's hk₀) hkl.symm⟩
  rcases hs'N l hl with hl₀ | hl₀
  · have hl := (ZFSet.mem_sep.mp hl₀).1
    exact ⟨hsl k hk l hl hkl, hsl l hl k hk hkl.symm⟩
  have hTm {k x n} (hk : k ∈ I) (hx : x ∈ aleph1In V) (hn : n ∈ ZFSet.omega) (h : Tr g k x n) :
      x ∈ T := ZFSet.mem_sep.mpr ⟨hx, k, hk, n, hn, h⟩
  constructor
  · rintro ⟨x, hx, y, hy, i, hi, i', hi', h1, h2, h3⟩
    have hxT := hTm (hsI hk) hx hi h1
    have hyT := hTm (hs'I hl) hy hi' h2
    exact (hj y (hl₀ y hyT i' hi' h2) x (hρm hk hk₀ hxT hi h1)).2
      (mem_blockOrder.mpr ⟨hxT, hyT, .inr h3⟩)
  · rintro ⟨y, hy, x, hx, i', hi', i, hi, h2, h1, h3⟩
    have hxT := hTm (hsI hk) hx hi h1
    have hyT := hTm (hs'I hl) hy hi' h2
    exact (hj y (hl₀ y hyT i' hi' h2) x (hρm hk hk₀ hxT hi h1)).1
      (mem_blockOrder.mpr ⟨hyT, hxT, .inr h3⟩)

/-- **The poset keeps the systems of sequences of nodes.** For each named set of objects there is a
countable ordinal which is settled by all conditions. -/
theorem exists_settles (h : IsBlocks V I g m)
    (hD : IsCopyData V S (blockSet V I g) (blockOrder V R I g)) (hb : b ∈ aleph1In V)
    {D : ZFSet.{u}} (hF : SubOstaszewski.IsFamily (familyPoset V hR hI hg) (objects V S b) D) :
    ∃ β ∈ aleph1In V, ∀ q, Approximation.Settles (familyPoset V hR hI hg) (finSeqs ZFSet.omega)
      (objects V S b) (lefts V S b) (rights V S b) D β q := by
  obtain ⟨L, hL, ham⟩ := exists_amalgam (hR := hR) (hI := hI) (hg := hg) h hD hb
  obtain ⟨θ, K, hK, hKl⟩ := PartitionForcing.exists_model (V := V) (xs := D :: L) (by
    simp only [List.mem_cons, forall_eq_or_imp]
    exact ⟨hF.mem, hL⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hKl
  refine ⟨_, hK.height_mem, fun q t _ r hr ↦ ?_⟩
  by_cases hd : ∃ r', (familyPoset V hR hI hg).Le r' r ∧ ∃ o ∈ objects V S b,
      Tr (rights V S b) o (Model.height V K) t ∧ ZFSet.pair r' o ∈ D
  · obtain ⟨r', hr', o, ho, hoR, hro⟩ := hd
    obtain ⟨s', hs', -, o', ho', h1, h2, w, -, hwr, hws⟩ :=
      ham θ K hK hKl.2 D hKl.1 r' hr'.mem_left o ho hro t hoR
    exact ⟨w, hwr.trans hr', .inl ⟨o', ho', h2, hF.down h1 hws⟩⟩
  · push Not at hd
    exact ⟨r, (familyPoset V hR hI hg).le_refl r hr.mem_left, .inr hd⟩

/-- **The poset is ccc.** -/
theorem hasCCC_familyPoset (h : IsBlocks V I g m)
    (hD : IsCopyData V S (blockSet V I g) (blockOrder V R I g)) :
    HasCCC V (familyPoset V hR hI hg) := by
  intro A hA hAa
  have h0 : ∅ ∈ aleph1In V := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hO := objects_mem hD.nodes.mem (trans aleph1In_mem h0)
  obtain ⟨L, hL, ham⟩ := exists_amalgam (hR := hR) (hI := hI) (hg := hg) h hD h0
  obtain ⟨θ, K, hK, hKl⟩ := PartitionForcing.exists_model (V := V)
    (xs := A :: objects V S ∅ :: L) (by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨hA, hO, hL⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hKl
  obtain ⟨hAK, hOK, hLK⟩ := hKl
  by_contra hu
  obtain ⟨s, hs, hsK⟩ : ∃ s ∈ A, s ∉ K := by
    by_contra! hno
    exact hu (isCountableIn_of_subset hA hK.elem.1 (fun s hs ↦ hno s hs) hK.elem.2.1)
  have hδ := hK.height_mem
  have ho : ZFSet.pair (Model.height V K) (ZFSet.pair (tup 0 id) ∅) ∈ objects V S ∅ := by
    refine mem_objects.mpr ⟨hδ, tup_mem _ _, mem_finSets.mpr ⟨ZFSet.empty_subset _,
      Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩, ?_, fun x hx ↦
        (ZFSet.notMem_empty x hx).elim, fun i _ j _ n _ k _ hi ↦ ?_⟩
    · rcases (isOrdinal_aleph1In (M := V)).mem h0 |>.mem_trichotomous
        ((isOrdinal_aleph1In (M := V)).mem hδ) with h | h | h
      exacts [.inl h, .inr h, (ZFSet.notMem_empty _ h).elim]
    · obtain ⟨j, hj, -⟩ := pair_mem_tup.mp hi
      exact (Nat.not_lt_zero j hj).elim
  obtain ⟨s', hs', hs'K, o', ho', hD', -, hc⟩ := ham θ K hK hLK (ZFSet.prod A (objects V S ∅))
    (TreePoset.model_prod_mem hK hAK hOK) s (hAa.1 hs) _ ho (ZFSet.pair_mem_prod.mpr ⟨hs, ho⟩)
      (tup 0 id) ((tr_rights_tup ho).mpr ⟨hδ, .inr rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩)
  exact hAa.2 s hs s' (ZFSet.pair_mem_prod.mp hD').1 (fun he ↦ hsK (he ▸ hs'K)) hc

assert_standard_axioms exists_settles
assert_standard_axioms hasCCC_familyPoset

end TopologyByExample.Forcing.PnRows
