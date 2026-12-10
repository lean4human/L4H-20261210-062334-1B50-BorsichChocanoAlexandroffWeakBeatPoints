import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.UpperLowerSetTopology

open Set Topology

universe u

def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [TopologicalSpace G] [Group G] [T0Space G]
    [AlexandrovDiscrete G] [ContinuousMul G],
    ¬ CompactSpace G →
      ((∃ g : G, ContractibleSpace ↥(nhdsKer ({g} : Set G) \ {g}) ∨
        ContractibleSpace ↥(closure ({g} : Set G) \ {g})) ↔ ¬ DiscreteTopology G)
