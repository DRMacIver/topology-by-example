/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.FullNormality

/-!
# A countable rigid semiregular space with the fixed-point property

On ℕ with an extra symbol ∞, take the following family of nonempty subsets.
Include all singletons, every tail with ∞ adjoined, and the set of even
numbers with ∞ adjoined. Order the family by reverse inclusion and give
it the upper-set topology. The singletons detect the order, so principal
opens are regular open. The first proper tail and the even set have
infinitely many common upper bounds, each maximal. This breaks coherence.

Every increasing sequence has a supremum. Iteration from the bottom
gives a fixed point for any monotone self-map, possibly at ∞. But the
supremum of the chain of tails is isolated, so the space fails the
specialization closure condition of a d-space. Rigidity follows because
only tails begin strictly increasing chains with at least three terms.
The tail order and membership in the tails then distinguish every point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.EvenTails

open FrontierMined Topology.IsUpperSet

private inductive X
  | tail (n : ℕ)
  | even
  | atom (n : ℕ)
  | tip
  deriving Countable

open X

private def below : X → X → Prop
  | tail m, tail n => m ≤ n
  | tail m, even => m = 0
  | tail m, atom n => m ≤ n
  | tail _, tip => True
  | even, even => True
  | even, atom n => n % 2 = 0
  | even, tip => True
  | atom m, atom n => m = n
  | tip, tip => True
  | _, _ => False

private instance : PartialOrder X where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢ <;> omega
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k <;> simp <;> omega

private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem bottom (x : X) : tail 0 ≤ x := by
  change below _ _
  cases x <;> simp [below]

private theorem atom_max (n : ℕ) : IsMax (atom n) := by
  rintro (_ | _ | m | _) h
  · exact False.elim h
  · exact False.elim h
  · exact (show n = m from h).symm
  · exact False.elim h

private theorem tip_max : IsMax tip := by
  intro x h
  cases x <;> first | exact le_rfl | exact False.elim h

private theorem max_le {x y : X} (h : ∀ z, IsMax z → y ≤ z → x ≤ z) : x ≤ y := by
  cases y with
  | atom n => exact h _ (atom_max n) le_rfl
  | tip => exact h _ tip_max le_rfl
  | even =>
    have a := h _ (atom_max 0) rfl
    have b := h _ tip_max trivial
    cases x <;> change below _ _ at a b ⊢ <;> simp only [below] at a b ⊢
    omega
  | tail n =>
    have a := h _ (atom_max n) (le_refl n)
    have b := h _ (atom_max (n+1)) (Nat.le_succ n)
    have c := h _ tip_max trivial
    cases x <;> change below _ _ at a b c ⊢ <;> simp only [below] at a b c ⊢ <;> omega

private theorem cone_open (x : X) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_regular (x : X) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone_open x))
  intro y hy
  refine max_le fun z hz hyz ↦ ?_
  have hcl := interior_subset (isOpen_iff_isUpperSet.mp isOpen_interior hyz hy)
  obtain ⟨w, hw, hx⟩ := mem_closure_iff.mp hcl _ (cone_open z) self_mem_Ici
  exact le_trans hx (hz hw)

private instance : SemiregularSpace X where
  isTopologicalBasis :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
      fun x _ hx ho ↦ ⟨Ici x, cone_regular x, self_mem_Ici,
        fun _ hy ↦ isOpen_iff_isUpperSet.mp ho hy hx⟩

private theorem cone_compact (x : X) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  have hk := h.isCompact_inter _ _ (cone_compact (tail 1)) (IsOpen.isSaturated (cone_open _))
    (cone_compact even) (IsOpen.isSaturated (cone_open _))
  let S := Ici (tail 1) ∩ Ici even
  have hm (x) (hx : x ∈ S) : IsMax x := by
    cases x with
    | atom n => exact atom_max n
    | tip => exact tip_max
    | tail n => exact False.elim hx.2
    | even => exact False.elim (Nat.one_ne_zero hx.1)
  have hf : S.Finite := by
    have hc : S ⊆ ⋃ x : S, Ici x.val := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, self_mem_Ici⟩
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover _ (fun _ ↦ cone_open _) hc
    refine ((t.finite_toSet).image Subtype.val).subset ?_
    intro x hx
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (ht hx)
    exact ⟨y, hy, le_antisymm he (hm _ y.property he)⟩
  have hinj : Function.Injective (fun n ↦ atom (2*n+2)) :=
    fun _ _ e ↦ by have := atom.inj e; omega
  have hr : range (fun n ↦ atom (2*n+2)) ⊆ S := by
    rintro _ ⟨n, rfl⟩
    exact ⟨show 1 ≤ 2*n+2 by omega, show (2*n+2) % 2 = 0 by omega⟩
  exact (infinite_range_of_injective hinj) (hf.subset hr)


private theorem top_tail (x : X) (h : ∀ n, tail n ≤ x) : x = tip := by
  cases x with
  | tail n | atom n => exact ((Nat.lt_succ_self n).not_ge (h (n+1))).elim
  | even => exact (Nat.one_ne_zero (h 1)).elim
  | tip => rfl

private instance : FixedPointProperty X where
  out f hf := by
    have hm : Monotone f := fun _ _ h ↦ specializes_iff_le.mp ((specializes_iff_le.mpr h).map hf)
    by_contra! h
    have nonmax (x : X) (hx : x ≤ f x) (m : IsMax x) : False :=
      h x (le_antisymm (m hx) hx)
    have ht (n : ℕ) : tail n ≤ f (tail n) := by
      induction n with
      | zero => exact bottom _
      | succ n ih =>
        have h' := hm ih
        cases he : f (tail n) with
        | tail k =>
          rw [he] at ih
          have hl : n + 1 ≤ k := Nat.lt_of_le_of_ne ih
            (fun hnk ↦ h _ (he.trans (congrArg tail hnk.symm)))
          exact le_trans (show tail (n+1) ≤ tail k from hl)
            (he ▸ hm (show tail n ≤ tail (n+1) from Nat.le_succ n))
        | atom k => exact (nonmax _ h' (he.symm ▸ atom_max k)).elim
        | tip => exact (nonmax _ h' (he.symm ▸ tip_max)).elim
        | even =>
          rw [he] at h'
          have h'' := hm h'
          cases he' : f even with
          | tail _ => rw [he'] at h'; exact False.elim h'
          | even => exact (h _ he').elim
          | atom k => exact (nonmax _ h'' (he'.symm ▸ atom_max k)).elim
          | tip => exact (nonmax _ h'' (he'.symm ▸ tip_max)).elim
    exact h _ (top_tail _ fun n ↦ le_trans (ht n) (hm (show tail n ≤ tip from trivial)))

private theorem spec {x y : X} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans specializes_iff_le

private theorem not_d : ¬DSpace X := by
  intro h
  have hd : DirectedOn SpecLE (range tail) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨tail (max m n), mem_range_self _, spec.mpr (le_max_left m n),
      spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, hc⟩ := h.exists_lub_and_mem_closure _ (range_nonempty tail) hd
  rw [top_tail x (fun n ↦ spec.mp (hx.1 _ (mem_range_self n)))] at hc
  obtain ⟨_, h', n, rfl⟩ := mem_closure_iff.mp hc _ (cone_open tip) self_mem_Ici
  exact False.elim h'

private theorem not_well : ¬WellFilteredSpace X := fun _ ↦ not_d dSpace_of_wellFilteredSpace

private theorem not_sober : ¬SoberSpace X := fun _ ↦ not_well wellFilteredSpace_of_soberSpace

private theorem order (e : X ≃ₜ X) {x y} : e x ≤ e y ↔ x ≤ y := by
  rw [← specializes_iff_le, ← specializes_iff_le]
  exact e.isInducing.specializes_iff

private theorem long_chain {x y z : X} (hxy : x ≤ y) (hyz : y ≤ z)
    (hne : x ≠ y) (hne' : y ≠ z) : ∃ n, x = tail n := by
  have h (m : IsMax x) : False := hne (le_antisymm hxy (m hxy))
  have h' (m : IsMax y) : False := hne' (le_antisymm hyz (m hyz))
  cases x with
  | tail n => exact ⟨n, rfl⟩
  | atom n => exact (h (atom_max n)).elim
  | tip => exact (h tip_max).elim
  | even =>
    cases y with
    | tail _ => exact False.elim hxy
    | even => exact (hne rfl).elim
    | atom n => exact (h' (atom_max n)).elim
    | tip => exact (h' tip_max).elim

private theorem tail_le (e : X ≃ₜ X) (n : ℕ) : tail n ≤ e (tail n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    obtain ⟨k, he⟩ := long_chain
      ((order e).mpr (show tail n ≤ tail (n+1) from Nat.le_succ n))
      ((order e).mpr (show tail (n+1) ≤ tip from trivial))
      (e.injective.ne (fun h ↦ (Nat.ne_of_lt (Nat.lt_succ_self _)) (tail.inj h)))
      (e.injective.ne (by simp))
    rw [he]
    change n ≤ k
    by_contra! hlt
    have hle := ih k hlt
    conv_lhs at hle => rw [← he]
    exact hlt.not_ge ((order e).mp hle)

private theorem fixed_tail (e : X ≃ₜ X) (n : ℕ) : e (tail n) = tail n := by
  refine le_antisymm ?_ (tail_le e n)
  apply (order e.symm).mp
  rw [Homeomorph.symm_apply_apply]
  exact tail_le e.symm n

private theorem trace (e : X ≃ₜ X) (x : X) (n : ℕ) : tail n ≤ e x ↔ tail n ≤ x := by
  calc tail n ≤ e x ↔ e (tail n) ≤ e x := by rw [fixed_tail]
    _ ↔ tail n ≤ x := order e

private theorem fixed_tip (e : X ≃ₜ X) : e tip = tip :=
  top_tail _ fun n ↦ (trace e tip n).mpr trivial

private theorem fixed_even (e : X ≃ₜ X) : e even = even := by
  have h := (order e).mpr (show even ≤ tip from trivial)
  rw [fixed_tip] at h
  cases he : e even with
  | even => rfl
  | tail n => cases e.injective (he.trans (fixed_tail e n).symm)
  | tip => cases e.injective (he.trans (fixed_tip e).symm)
  | atom n => rw [he] at h; exact False.elim h

private instance : RigidSpace X where
  out e := by
    ext x
    cases x with
    | tail n => exact fixed_tail e n
    | tip => exact fixed_tip e
    | even => exact fixed_even e
    | atom n =>
      change e (atom n) = atom n
      cases he : e (atom n) with
      | tail j => cases e.injective (he.trans (fixed_tail e j).symm)
      | tip => cases e.injective (he.trans (fixed_tip e).symm)
      | even => cases e.injective (he.trans (fixed_even e).symm)
      | atom m =>
        have ht := trace e (atom n)
        simp only [he] at ht
        exact congrArg atom (le_antisymm ((ht m).mp (le_refl m)) ((ht n).mpr (le_refl n)))


private instance : UltraconnectedSpace X :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨tail 0, specializes_iff_le.mpr (bottom x), specializes_iff_le.mpr (bottom y)⟩

private instance : ContractibleSpace X :=
  SpecializationContractions.contractible_of_extremum (tail 0)
    (Or.inl fun x ↦ specializes_iff_le.mpr (bottom x))

private instance : FullyT4Space X where
  pointStar_refinement U ho hc := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (show tail 0 ∈ ⋃₀ U by rw [hc]; trivial)
    refine ⟨{V}, by simpa using ho V hv, ?_, ?_⟩
    · rw [sUnion_singleton]
      exact eq_univ_of_forall fun x ↦ isOpen_iff_isUpperSet.mp (ho V hv) (bottom x) hx
    · exact fun _ ↦ ⟨V, hv, fun _ he _ ↦ (mem_singleton_iff.mp he).le⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds x V h := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨Ici x, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), cone_compact x⟩

private instance : LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  refine ⟨Ici x, fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), cone_open x, self_mem_Ici,
    ⟨x, self_mem_Ici⟩, ?_⟩
  rintro A B ha hb hc ⟨a, hxa, hA⟩ ⟨b, hxb, hB⟩
  rcases hc self_mem_Ici with h | h
  · exact ⟨b, hxb, isOpen_iff_isUpperSet.mp ha hxb h, hB⟩
  · exact ⟨a, hxa, hA, isOpen_iff_isUpperSet.mp hb hxa h⟩

private instance : PSpace X where
  isOpen_of_isGδ S h := by
    obtain ⟨U, hu, rfl⟩ := h.eq_iInter_nat
    exact isOpen_iInter hu

private instance : SecondCountableTopology X := by
  have : BSpace X := bSpace_of_alexandrovDiscrete
  have : CSpace X := cSpace_of_bSpace
  exact secondCountableTopology_of_countable_of_cSpace

private instance : HereditarilySeparableSpace X := CompactHausdorff.countable_hereditarilySeparable
private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

private instance : WellFoundedLT X := by
  classical
  rw [WellFounded.wellFoundedLT_iff_exists_minimal]
  intro S hs
  by_cases h : ∃ n, tail n ∈ S
  · refine ⟨tail (Nat.find h), Nat.find_spec h, ?_⟩
    intro x hx hl
    cases x with
    | tail m => exact Nat.find_min' h hx
    | _ => exact False.elim hl
  have h' : ∀ n, tail n ∉ S := fun n hn ↦ h ⟨n, hn⟩
  by_cases he : even ∈ S
  · refine ⟨even, he, ?_⟩
    intro x hx hl
    cases x with
    | even => exact le_rfl
    | tail n => exact (h' n hx).elim
    | _ => exact False.elim hl
  obtain ⟨x, hx⟩ := hs
  refine ⟨x, hx, ?_⟩
  intro y hy hl
  cases y with
  | even => exact (he hy).elim
  | tail n => exact (h' n hy).elim
  | atom n => exact atom_max n hl
  | tip => exact tip_max hl

private theorem finite_nonmaximal (S : Set X) :
    {x : X | Minimal (· ∈ S) x ∧ ¬IsMax x}.Finite := by
  let T := {x : X | Minimal (· ∈ S) x ∧ ∃ n, x = tail n}
  have hs : T.Subsingleton := by
    rintro _ ⟨hx, m, rfl⟩ _ ⟨hy, n, rfl⟩
    rcases le_total m n with h | h
    · exact le_antisymm h (hy.2 hx.1 h)
    · exact le_antisymm (hx.2 hy.1 h) h
  refine (hs.finite.insert even).subset ?_
  rintro x ⟨h, h'⟩
  cases x with
  | atom n => exact (h' (atom_max n)).elim
  | tip => exact (h' tip_max).elim
  | even => exact Or.inl rfl
  | tail n => exact Or.inr ⟨h, n, rfl⟩

private instance : HereditarilyParacompactSpace X where
  out S := by
    refine ⟨fun α U ho hc ↦ ?_⟩
    let M := {x : X | Minimal (· ∈ S) x}
    let V (x : M) : Set S := Subtype.val ⁻¹' Ici x.val
    have hv (x : M) : IsOpen (V x) := (cone_open _).preimage continuous_subtypeVal
    refine ⟨M, V, hv, ?_, ?_, ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨y, hxy, hy⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x.val x.property
      exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩
    · intro x
      refine ⟨Subtype.val ⁻¹' Ici x.val,
        ((cone_open _).preimage continuous_subtypeVal).mem_nhds self_mem_Ici, ?_⟩
      refine (((finite_nonmaximal S).insert x.val).preimage Subtype.val_injective.injOn).subset ?_
      rintro y ⟨z, hy, hx⟩
      by_cases hm : IsMax y.val
      · have he : x.val ≤ y.val := le_trans hx (hm hy)
        exact Or.inl (le_antisymm (y.property.2 x.property he) he)
      exact Or.inr ⟨y.property, hm⟩
    intro x
    let y : S := ⟨x.val, x.property.1⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ a, U a by rw [hc]; trivial)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun _ hy ↦ isOpen_iff_isUpperSet.mp hw hy hi

public section

/-- TBE-OP-8632. Connected, semiregular, not coherent. -/
theorem op8632 : Curated100Frontier8632 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9209. Semiregular, $T_0$, not sober. -/
theorem op9209 : Curated100Frontier9209 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9371. Alexandrov, fixed-point property, not sober. -/
theorem op9371 : Curated100Frontier9371 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9443. Semiregular, ultraconnected, not coherent. -/
theorem op9443 : Curated100Frontier9443 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9791. Fixed-point property, $P$-space, not well-filtered. -/
theorem op9791 : Curated100Frontier9791 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_well⟩

/-- TBE-OP-9891. Fixed-point property, $P$-space, not a $d$-space. -/
theorem op9891 : Curated100Frontier9891 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-9937. Locally connected, semiregular, not coherent. -/
theorem op9937 : Curated100Frontier9937 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9966. Alexandrov, semiregular, not coherent. -/
theorem op9966 : Curated100Frontier9966 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10174. Normal, semiregular, not coherent. -/
theorem op10174 : Curated100Frontier10174 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10371. Semiregular, simply connected, not coherent. -/
theorem op10371 : Curated100Frontier10371 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10410. Locally compact, semiregular, not coherent. -/
theorem op10410 : Curated100Frontier10410 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10411. Semiregular, strongly connected, not coherent. -/
theorem op10411 : Curated100Frontier10411 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10454. Contractible, semiregular, not coherent. -/
theorem op10454 : Curated100Frontier10454 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10466. Fixed-point property, semiregular, not a $d$-space. -/
theorem op10466 : Curated100Frontier10466 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10467. Rigid, semiregular, not a $d$-space. -/
theorem op10467 : Curated100Frontier10467 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10502. Semiregular, $T_0$, not a $d$-space. -/
theorem op10502 : Curated100Frontier10502 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10529. Fully $T_4$, semiregular, not coherent. -/
theorem op10529 : Curated100Frontier10529 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10580. Countable, fixed-point property, not a $d$-space. -/
theorem op10580 : Curated100Frontier10580 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10626. Rigid, semiregular, not coherent. -/
theorem op10626 : Curated100Frontier10626 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10779. Core compact, semiregular, not coherent. -/
theorem op10779 : Curated100Frontier10779 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10800. Fixed-point property, hereditarily separable, not a $d$-space. -/
theorem op10800 : Curated100Frontier10800 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10801. Fixed-point property, second countable, not a $d$-space. -/
theorem op10801 : Curated100Frontier10801 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10847. Fixed-point property, semiregular, not sober. -/
theorem op10847 : Curated100Frontier10847 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10867. Rigid, semiregular, not sober. -/
theorem op10867 : Curated100Frontier10867 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10954. Size below the continuum, fixed-point property, not a $d$-space. -/
theorem op10954 : Curated100Frontier10954 :=
  ⟨X, inferInstance, small, inferInstance, not_d⟩

/-- TBE-OP-11033. Fixed-point property, semiregular, not coherent. -/
theorem op11033 : Curated100Frontier11033 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11037. $P$-space, semiregular, not coherent. -/
theorem op11037 : Curated100Frontier11037 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11058. Fixed-point property, countable dispersion set, not a $d$-space. -/
theorem op11058 : Curated100Frontier11058 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-11059. Fixed-point property, $σ$-locally finite base, not a $d$-space. -/
theorem op11059 : Curated100Frontier11059 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-11137. Hereditarily paracompact, semiregular, not coherent. -/
theorem op11137 : Curated100Frontier11137 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.EvenTails
